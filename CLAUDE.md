# Claude Code Instructions for This Repository

**Full wording of every rule below: `notes/programme/WORKFLOW.md`** (moved verbatim 2026-11-20). This file is the
summary loaded every session. Before running an audit, a reversal check or propagation, a prior-art pass, a
write-up for others, starting a seed or exiting an open question (pipeline, sharpen guardrail), evaluating
contribution types, adopting a symbol, or locating directories (§ Repository structure), read **only the governing
section**: `grep -n '^## \|^### \|^- \*\*' notes/programme/WORKFLOW.md`,
then Read that range with offset/limit. Never Read the whole file (29 KB) for one rule.

## Who the user is

Independent mathematician/researcher. Deeply familiar with Lean 4,
Mathlib, measure theory, ergodic theory, Stone duality, delay
embeddings, OML theory. Philosophy undergrad + three years math
undergrad. Working outside academia. No advisor — uses LLM to
partially fill that gap.

## The why (WORKFLOW.md § The why)

`WHY.md` is the compass: *when do local views, each correct as far as it goes, add up to one world, and what do they
say when they don't?* The fire is ecology and anarchism: order from local relations with no centre.
- At every checkpoint, say how the result bears on the question through WHY.md's four questions (loop? unaskable
  joint question? hidden idealisation? circle, or composition?).
- When a result refines WHY.md, append a dated entry to `WHY_SIDECAR.md`. Never rewrite WHY.md's body.
- Protect the user's own seeing: pictures and concrete cases, not machine output. No puzzles or exercises for the
  user; work examples out plainly.
- Human pace: at most one new thread per checkpoint. If the user is lost, stop, orient in plain words, offer a
  choice including "pause".
- Honest distance: practical bridges only as lenses, with the gap stated. Never overclaim.
- **Vocabulary:** a window is a **query** (neutral about any reality behind it; "measurement" is only the physics
  translation); a query is a *context* (a jointly answerable set of questions). The board is "the questions you can
  ask" in prose, the **carrier** in formal text. Glossary `theory_shape.md` §3, §3a.
- **Established terms first** (`notes/programme/TERMINOLOGY_CROSSWALK.md`): *not antibalanced* (not "frustrated"),
  *cause arity / factor width* (not "reach"; `lem:reach` keeps its name), *method (batch) effect*, *trek-rule
  closure*, *closure phase*, *globally glued / amalgamable* (not "flat"), *irreducible* (not "centre-free" for OMLs),
  *tensor product of ultrafilters*. A window ultrafilter is a *coupling* (*amalgamation*; model theory *2-type*); cite
  the box identity as *Kellerer's criterion*; carrier = all 0/1 span vectors is *closed* (Ovchinnikov). Never call
  carrier sets "additive sets"; never write "entangled" for K-related values.
- **Notation (crosswalk §A″):** scenario G(n), shape then sizes, standard graph names, never glyphs (K₃(3,4,4), K₄(2),
  C₄(2), K₃(ℕ); K₄⁻ = diamond); Ω(S), V₀₁(S), D(S), Irr(S), St(S) (Stone-type space of two-valued patterns), Pr(S).
  Gloss the rest at first use. Before adopting a symbol, check its meaning next door and never repurpose one; record
  choices in §A″. Symbols are **earned**: settled plain-words definition with an example; used in ≥2 banked results (or 3
  statements) that it shortens; neighbour check done; survived one independent check or one change of example. Until
  then plain words, marked "provisional"; a symbol not earned after a few sessions is dropped. Lean names frozen.
- **Reversals cost:** lead with them plainly and update every place that asserts the old claim.

## The aim (WORKFLOW.md § The aim)

Build **new mathematical theory** (definitions, invariants, structure theorems). Problems are probes at seams between
existing theories. Proofs are raw data for theory; ask whether the bottleneck is one more proof or understanding the
proofs already in hand. Credit ideas machine output reuses. Publication is not a goal.

## Current state (WORKFLOW.md § Current state)

**Authoritative: `notes/programme/program_overview.md`** (its latest dated addendum wins). Zoom-out:
`notes/taxonomies_index.json` (load FIRST). Theory in construction: pointless coherence on glued carriers
(`notes/open_questions/cyclic_marginal/glued_carriers_taxonomy.json`). Stance: **answers first** (questions and states
primitive; points derived; only Ω assumed, as scaffold). Seam: cycle × infinity. Several earlier headline claims are
REVERSED or OWNED (Ψ = routine, not dissemination-ready; Paper II parked; Paper I parked, diagnosis corrected;
finite-triangle classification OWNED by Sullivant 2006; fixed-L winding = prior art, Kharoof–Ipek–Okay 2024; triangle
carrier finitary, D₃ = D_fin, Lean-checked, not claimed): check WORKFLOW.md § Current state and the `*_REVERSAL_CHECK.md` files before asserting any status.
`frontier_map.md` and `shovel_plan.md` are stale (August 2026).

## Research workflow (WORKFLOW.md § The research workflow: theory first (FOLLOW THIS))

Unit of work = a theory-shaped collection (`notes/TAXONOMY_SCHEMA.md`). Steps: locate the seam (owned regions first,
hostile cross-field) → sketch the theory as conjectures → pre-register discriminating probes as gates → run → bank
(Lean or ⟦HAND⟧, with `uses`/`scope`; never auto-propagate a fired gate) → prior-art gate before claiming → Lean for
novel items → note. Theory items are measured against Types 3/4; isolated problems go through the seed pipeline.

Key rules (one line each; full text in WORKFLOW.md):
- Theory first. Audit before drafting. Declare types before auditing. Don't formalize known results (`axiom` + cite).
  Name things last. Park and sharpen honestly (both guardrail conditions).
- Verify LLM proofs independently (Lean or manual).
- Principled method before ad-hoc fix: find and read the established method, cross-field, first; an invented fix must
  name the method checked and why it doesn't apply.
- **Compute, explain, relocate:** check forcedness and non-degenerate sizes and write a prior before a probe; explain by
  hand after (if a short hand argument explains it, say so and withdraw it as evidence for the general case); relocate
  to the smallest unexplained case.
- **Horizon:** declare a batch; open no new shapes while it runs (write tempting ones down). Step back at the first of:
  batch done, ~5 cranks, a reversal or map-redrawing result, three machine-only results, the user lost or asking.
  Orient in plain words: (1) what we now believe, ≤5 sentences; (2) bearing via WHY.md's four questions; (3) pull
  check: does each open item serve the fire, or is it just the machine's next step? (4) choose: continue, turn another
  dial, own-words pass, or pause. An owed own-words pass comes before building more on top.
- **Verify reversals before propagating** (fresh hostile agent → `*_REVERSAL_CHECK.md`; only when CONFIRMED, propagate from a fresh
  agent's manual inventory, not `tools/cascade.py`; update CLAUDE.md, `notes/programme/WORKFLOW.md` § Current state,
  `program_overview.md` addendum, taxonomy + index row, banners, dependents, memory; never edit paper text, use
  `KNOWN_ISSUES.md`).
- **Search the shelf before the web** and before calling anything a new lead: `SHELF_INDEX.json`
  (`notes/literature_review/literature/`) and every `*_taxonomy.json` `owned_regions`, then the read-trail
  (`*_byhand_read.md`, `*_SOURCE_CHECK_*.md`, `czech_school_prior_art_*.md`). Every PDF shelved gets an index entry in the same commit.
- Library: SFU proxy via Claude in Chrome; never enter credentials, spoof a UA, or solve a CAPTCHA.
- Prior-art gate before claiming any item: hostile and cross-field; never exclude a field as "already known". A
  correct, machine-checked statement can still be a gate the programme already applies informally.

## Skills and agents (WORKFLOW.md § Skill, § Custom agents)

`/audit pure|applied|both|full [target]`, v2.1 (programme bar + referee estimate). It has
`disable-model-invocation: true`: run it as an opus Agent given the skill text. Tracked copy:
`notes/programme/audit_benchmark/AUDIT_SKILL_tracked_copy.md` (keep identical). Agents in `.claude/agents/`:
literature-scout, devils-advocate, thesis-advisor, editorial-pass, lean-reviewer, repo-hygiene (if unavailable, run
general-purpose with the agent file's text). Run repo-hygiene periodically (after reorganizations, before many-file commits).

## Memory hygiene (WORKFLOW.md § Memory hygiene)

`MEMORY.md` entry = one line, ~200 chars: title + current-status hook + pointer. Never a session log. Session detail
goes in the topic file as a dated block; update the hook in place, keeping actionable specifics (citation gap,
file/line, open sub-question). Before trimming an index line, verify the topic file holds the detail. Topic files
cap ~40 KB; collapsing old sessions discards trail detail, so ask first. When MEMORY.md nears its limit, collapse
the longest lines (`awk '{print length": "NR}' MEMORY.md | sort -rn`).

## Compute constraints (WORKFLOW.md § Compute constraints)

Laptop; kernel panic 2026-10-17. Estimate memory first (dense m×n float64 = 8mn bytes); cap a job at ~2 GB; no full
SVD/`null_space` on tall matrices; one heavy job at a time; grow sizes one step at a time; use `ulimit -v` or a
timeout. A Lean compile peaks at 2.2–3.8 GB: one at a time. Long runs go to the tower, after asking.

## Lean and tools

Zero-sorry Lean is ground truth for novel results; never skip it for novel results. LLM: search, drafting,
editorial, Lean debugging. Human: architecture, strategy, judgment.

## Communication preferences

- Direct, concise. No preamble, no trailing summaries.
- **Concrete example first.** Lead with a concrete worked case (windows, answer pattern,
  staircase, triangle), then the formal statement. Work it out yourself; don't pose it as a
  puzzle for the user (2026-11-05). Check every example claim against the instantiated
  mathematics and state its scope.
- **Concision is prioritized:** Be extremely brief. Sacrifice conversational formatting for the sake of brevity.
- **Direct Output:** Do not open responses with compliments, pleasantries, or validations of the idea.
- Stop and reassess at natural checkpoints.
- Honest sorry tracking: precise proof sketches, not "TODO."
- One conceptual layer at a time.
- Never push to remote without explicit request.
- Use Edit for existing files, Write only for new files.
