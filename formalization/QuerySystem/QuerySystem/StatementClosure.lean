/-
`#statement_closure thm` lists every project definition the STATEMENT of `thm` unfolds to: the constants
its type mentions that are declared in this project, followed through definition bodies and the types
of constructors, never through proofs. It is a reading aid for the statement audit
(`notes/programme/WORKFLOW.md` § Lean as verification): a card must show these definitions, because a
proved theorem says only what its definitions say (Pollack 1998: "the definitions used hereditarily in
stating the formal theorem").
-/
import Lean

open Lean Elab Command

namespace StatementClosure

/-- Is `n` declared in this project (or in the current file)? -/
def isProject (env : Environment) (n : Name) : Bool :=
  match env.getModuleIdxFor? n with
  | some idx => (env.header.moduleNames[idx.toNat]!).getRoot == `QuerySystem
  | none => true

/-- Collect the project constants an expression mentions, following definition bodies and the
types of constructors, never proofs. -/
partial def visit (env : Environment) (e : Expr) : StateM NameSet Unit := do
  for c in e.getUsedConstants do
    if isProject env c && !(← get).contains c then
      modify (·.insert c)
      match env.find? c with
      | some (.defnInfo d) => visit env d.type; visit env d.value
      | some (.inductInfo i) =>
          visit env i.type
          for k in i.ctors do
            if let some ci := env.find? k then visit env ci.type
      | some ci => visit env ci.type
      | none => pure ()

/-- `#statement_closure thm` lists every project definition the statement of `thm` unfolds to. -/
elab "#statement_closure " id:ident : command => do
  let env ← getEnv
  let n ← liftCoreM <| realizeGlobalConstNoOverloadWithInfo id
  let some ci := env.find? n | throwError "unknown constant {n}"
  let (_, s) := (visit env ci.type).run {}
  let names := (s.toList.filter (!·.isInternal)).map toString |>.toArray.qsort (· < ·)
  logInfo m!"{n}: {names.toList}"

end StatementClosure
