# Programme working rules: full text

Moved verbatim from `CLAUDE.md` on 2026-11-20 to shrink the context loaded every session. `CLAUDE.md` keeps a
short version of each section with a pointer here. **This file is the full, authoritative wording.** When a rule
changes, edit it here and update its one-line summary in `CLAUDE.md`. Status claims below are as of the move
(e.g. the structure block's "dissemination-ready" for `sigma_essential/` is superseded by the 2026-10-27 reversal); for
status, `program_overview.md`'s latest addendum and `CLAUDE.md` § Current state win.

## The why (read first; added 2026-10-17)

**`WHY.md` is the compass the mathematics answers to.** The question it holds: *when do local
views, each correct as far as it goes, add up to one world, and what do they say when they
don't?* Practically, what lights the fire is **ecology and anarchism**: how order arises from
local relations with no centre holding it together. The user wants the work to resurface in the
world, not to stay in an ivory tower. It is not mathematical content, but it guides every agent.

**Operational:**
- **At every checkpoint, say how the result bears on the question.** Use WHY.md's four questions:
  loop? unaskable joint question? hidden idealisation? circle, or composition?
- **Keep the WHY sidecar (adopted 2026-11-06).** When a result refines, extends or tempers WHY.md, append a dated entry to
  `WHY_SIDECAR.md` (claim; status owned/ours/lens; where it lives). Never rewrite WHY.md's body: it stays in the author's voice.
- **Protect the user's own seeing.** The spark lives in pictures and concrete cases understood,
  not in machine output. Don't bury the user in generated Lean or enumerations.
  **Do not set puzzles or exercises for the user by default** (user, 2026-11-05): work the
  example out in the conversation, plainly, and let the user step in if they want to.
- **Go at a human pace.** At most one new thread per checkpoint. If the user says they are lost,
  stop adding: orient in plain language, then offer a choice, including "pause".
- **Honest distance.** Name practical bridges (ecology, commons, inference, data merging) only as
  lenses and questions, with the gap to applicability stated. Never overclaim.
- **Vocabulary.** In prose a window is a **query** (the repo's word; neutral about any reality
  behind it), and "measurement" is the physics translation. The board is "**the questions you can
  ask**" in prose and the **carrier** in formal text. Glossary: `theory_shape.md` §3 and §3a. Avoid
  private jargon like "board" without saying what it is. A query is a *context* (a jointly answerable
  set of questions); "measurement" is only a loose translation.
- **Established terms first (crosswalk 2026-11-07).** `notes/programme/TERMINOLOGY_CROSSWALK.md` maps
  internal words to community names and owners. In new text use: *not antibalanced* (not "frustrated"),
  *cause arity / factor width* (not a centre's "reach"; `lem:reach` keeps its name), *method (batch) effect*,
  *trek-rule closure*, *closure phase*, *globally glued / amalgamable* (not "flat"), *irreducible* (not
  "centre-free" for OMLs), *tensor product of ultrafilters*. **Added 2026-11-12 (crosswalk §A′):** a window ultrafilter is a *coupling* (set theory: *amalgamation* of two ultrafilters; model theory: *2-type*); cite the box identity as *Kellerer's criterion*; "carrier = all 0/1 span vectors" is *closed* (Ovchinnikov); never call carrier sets "additive sets" (taken) and never write "entangled" for K-related values. **Notation (2026-11-13, crosswalk §A″):** write a scenario as G(n), shape then sizes, shapes by standard graph names and never glyphs (K₃(3,4,4), K₄(2), C₄(2), K₃(ℕ); K₄⁻ = diamond), with Ω(S), V₀₁(S) (adds up), D(S) (can be built), Irr(S), St(S) (two-valued patterns: the Stone-type space, conventional meaning kept), Pr(S) (all patterns, probabilities included). Gloss the rest at first use. Lean names stay frozen.
- **Notation: fit the neighbours, show the structure (user, 2026-11-13).** Choose symbols within the constraints of
  neighbouring fields, and let them emphasise structural connections.
  - Before adopting a symbol, check what it already means next door (logic, graph theory, statistics, quantum logic,
    Stone duality). Keep a conventional meaning intact or pick another symbol; never silently repurpose one.
  - Prefer established alphanumeric names to glyphs. Cases decided: shapes by graph names (K₃, C₄, K₄⁻), not triangle /
    box / lozenge symbols (modal operators); St(S) reserved for the Stone-type space of two-valued patterns, Pr(S) for
    all patterns; V₀₁ kept from earlier notes.
  - A good symbol makes a structural link visible (St recalls Stone duality; K_m, C_L recall chordality). If a
    notation hides a connection a neighbouring field would see, change the notation.
  - Record every choice in `notes/programme/TERMINOLOGY_CROSSWALK.md` §A″ with its reason.
- **Notation is earned (user, 2026-11-13).** A symbol should emerge from a well-formed exposition, not precede it.
  Until the thresholds are met, use plain words, and mark any shorthand "provisional" (working files and chat only).
  A symbol is **established** (enters the crosswalk as such, may be used in notes for others) only when all hold:
  1. the object has a settled definition, stated first in plain words with one worked example;
  2. it occurs in at least two banked results (or three statements) that become shorter or clearer with the symbol;
  3. the neighbour check is done (rule above);
  4. the definition has survived at least one independent check or one change of example without being revised.
  Same spirit as "Name things last". A symbol that has not earned its place after a few sessions is dropped.
- **Reversals cost.** When a result overturns something recently framed as central, lead with
  that, plainly, and update every place that asserts it.

## The aim: build new mathematical theory (adopted 2026-10-16)

The programme builds **new mathematical theory**: definitions, invariants and
structure theorems. **Problems are probes placed at seams between existing
theories.** They locate where theory is missing, and solving them is a means, not
the end. This theory-first orientation replaces the earlier problem-first one.
**Proof is raw data for theory building** (user, 2026-10-16). A proof's value lies
in what it reveals about structure: which objects matter, which invariant is
working, where a theory is missing. Proofs are not the product.

The refined source the user points to is 3Blue1Brown, "There's never been a better
time to go into math" (2026-10-16). Its frame:
- The research stack is: proving theorems → choosing what is worth asking
  (conjectures, taste) → **theory building** (Descartes' coordinates, Galois'
  groups, Grothendieck's rising sea). Then come applications and *motivated*
  exposition.
- "Good mathematicians prove theorems, great ones make conjectures, the greatest
  write definitions."
- Proof was long the proxy for understanding. It is now losing that role and
  becoming raw data, "like numerical calculation" or more digits of π.

**Operational consequences:**
- Treat LLM and Lean proofs as data. Read them for the *elements of simplicity*
  that recur, and weave those into definitions and theory.
- At each step ask: **is the bottleneck one more proof, or my understanding of
  the proofs I already have?** Often the right move is to close the laptop and
  rebuild the understanding by hand.
- Use proof machines like the answer key at the back of a textbook: available,
  but do the problem yourself first.
- Credit ideas that machine output reuses. This is the prior-art discipline.
- Explanation is part of the work: a theory is not a list of definitions but a
  motivated case for why these are the right structures.
Publication is not a goal. Papers may be shared eventually.

## Current state of the programme

**Authoritative state doc: `notes/programme/program_overview.md`.** Its
2026-10-16 addendum wins over anything older. `frontier_map.md` and
`shovel_plan.md` are stale (August 2026).

**Theory in construction: pointless coherence on glued carriers.** It concerns
finitely additive two-valued states on carriers glued from window events, and
which window-graph shape lets them be pointless.
- Load `notes/open_questions/cyclic_marginal/glued_carriers_taxonomy.json` (the
  first theory-shaped collection).
- Read `notes/open_questions/cyclic_marginal/order_without_a_centre.pdf` (the
  current note: Part I theory, Part II lived; §9 "Three kinds of twist"), and
  `definitions_draft.md` §16–22 for the latest results. The older
  `pointless_coherence.pdf` opens with the window puzzle.
- State (2026-10-21): the finite triangle is classified. It hides
  a probabilistic twist iff not compressed (sorted r₂≥4, r₃≥3). **2026-10-26 audit: this
  equivalence is OWNED (Sullivant 2006 Thm 2.4(2) + Prop 5.8, plus Farkas); surviving kernel =
  carrier contains all 0/1 span vectors at compressed sizes** (`hidden_failure/AUDIT_PHASE2.md`). **2026-11-10: holds at every finite size** (always closed, positive iff compressed; Lean core `box_iff_mem_of_finDet` + short hand identification, exact at 3×4×4; prior art weak pass; not claimed; `views_across_records/TRIANGLE_CONSEQUENCES_CHECK.md` C2). The yes/no
  pointless side needs infinity (Lean).
- **2026-11-10 (reversal of the open "triangle gate"): the triangle carrier is finitary.** D₃ = D_fin: every carrier
  set is three window events ⊔ one finite-grid pattern, so the window family determines the state. Evidence: hand proof, two independent checks; **fully machine-checked** the same day (`TriangleFinitary.lean`: `mem_dfin`, `state_ext`, `normal_form`, no `sorry`; alphabet ℕ); prior art: one weak scout pass, nearest sources unread; not claimed.
  Record: `notes/open_questions/views_across_records/TRIANGLE_D3_DFIN_REVERSAL_CHECK.md`. Pointless states on the triangle still exist (Lean).
- The seam: cycle × infinity.
- **Stance: answers first.** Questions and states (consistent answer patterns) are
  primitive. Points and ideal points are derived, earned or not. Only the
  possibility space Ω is assumed, as scaffold, not ontology. Keep every
  construction, puzzle and Lean definition consistent with this.

**Cycle side (former flagship, `papers/reconstruction/`).**
- The fixed-length winding criterion is prior art (Kharoof–Ipek–Okay 2024), so it
  is cited, not claimed.
- The open core is the reach lemma.
- Detail: `notes/open_questions/cyclic_marginal/cyclic_marginal_scoping.md`.

**Infinity side (σ-essential, `papers/sigma_essential/`).**
- The ZFC witness is machine-checked, BUT (reversal 2026-10-27, confirmed): the Lean `Psi` statement
  is a routine consequence of Binder–Navara + a 4-point fibre; only the essentially-irreducible form is
  UNCLEAR; measurable-cardinal remarks false; not dissemination-ready
  (`papers/sigma_essential/SIGMA_ESSENTIAL_REVERSAL_CHECK.md`).
- A countable witness on every ring L ≥ 4 is Lean-checked; no owner found after
  four passes (entry-level NOVEL 2026-10-27); not in the paper. **Active lead:** branch
  `countable-ring-witness`, seed `notes/open_questions/cyclic_marginal/countable_ring_witness/SEED.md`
  (Gate 1: does the cheap Binder–Navara route go countable?).
- The OML/lattice and Φ forms are open.

**Other papers.** Paper I is parked (diagnosis corrected 2026-10-27). Paper II was "the survivor" until
2026-10-27: REVERSED, now PARKED (PR_dual = Jauch–Piron representability renamed; three central claims
false; `~/Research/Philosophy/distributivity-and-realism/PAPER_II_REVERSAL_CHECK.md`).
`~/Research/Philosophy/spine/` (moved out of this repository 2026-11-22) is reference-only.

Zoom-out navigation: `notes/taxonomies_index.json` (load FIRST).

## The research workflow: theory first (FOLLOW THIS)

**The unit of work is a theory-shaped collection**, a taxonomy with objects,
theorems, conjectures, probes, examples and owned regions. See
`notes/TAXONOMY_SCHEMA.md` § Theory-shaped collections.

1. **Locate the seam.** Find where existing theories each own part of a region
   and none covers the joint.
   - Map what is owned first: hostile, cross-field prior art.
   - Record it as `owned_regions` with `owned_by`.
   - A framing that turns out to be owned is useful: it says where the seam is
     *not*.
2. **Sketch the theory.** State the objects, the candidate invariants, and the
   target structure theorem, all as conjectures in the collection.
3. **Choose probes.** Pick small, sharp cases that *discriminate* between
   conjectures. Pre-register each as a gate (outcomes → affected conjecture ids)
   before running it.
4. **Run probes.** Use oracles and computation, and hand proofs (flagged
   ⟦HAND⟧).
   - Follow **compute, explain, relocate** (Key rules): forcedness check first, hand explanation after, then move
     the question to the smallest unexplained case.
   - Check every puzzle or example claim against the instantiated mathematics,
     and record `scope`.
5. **Bank theory items.**
   - Theorems: Lean or ⟦hand⟧, with `uses` and `scope`.
   - Fire gates, dated, and update the conjectures.
   - Never auto-propagate a fired gate.
6. **Prior-art gate before *claiming* any item.** Run it hostile and
   cross-field, and never exclude a field as "already known".
7. **Formalize** novel items in Lean (ground truth).
8. **Write** a note once the theory has a shape: puzzle first, then mathematics.
   Papers are optional.

**Evaluation.**
- Theory items are measured against **Type 3** (method transfer) and **Type 4**
  (three new statements + one non-trivial result).
- Probes need no type.
- The full 7-type audit applies when a piece of work is written up for others.
- See `notes/programme/contribution_evaluation.md`.

### Subordinate: isolated problems (the former default pipeline)

A question not yet attached to any theory goes through the seed pipeline:
1. seed note in `notes/unsorted/` declaring its claimed contribution type(s) and
   bar;
2. `/audit full` (Phase 2 gate);
3. problem statement;
4. mathematical work;
5. Lean (novel results only);
6. draft;
7. second audit;
8. complete or park.

**Open questions** in `notes/open_questions/` stay dormant until new input, then
exit by promote / sharpen / kill.
- **Sharpen guardrail:** only when a standing check actually flipped and a
  concrete witness keeps the question live. Otherwise it is a kill.
- A seed or open question that turns out to probe a seam **moves into the
  theory's collection** as a probe or conjecture (re-parent by `id`).

### Contribution types (see `notes/programme/contribution_evaluation.md`):

Seeds are evaluated against 7 types, each with its own bar:
1. New theorem — is it known?
2. New proof — new technique, unexpected connection, or major simplification?
3. Unifying framework — does it enable method transfer (not just analogy)?
4. Vocabulary — three-statements test (3 new statements + 1 non-trivial result)
5. Impossibility — closes off an active direction or sharpens non-trivially?
6. Exposition/translation — named audience, inaccessible literature, non-trivial work?
7. Methodology — demonstrated advantage, sharp regimes, reproducible?

Broader lens, not broader standard. Each type has a concrete bar.

### Key rules:

- **Theory first.** Ask what a result says about the theory and which seam it
  probes before asking whether it is novel. Problems are probes.

- **Audit before you draft.** Never draft LaTeX for unaudited claims.
- **Declare types before you audit.** Seeds must commit to claimed
  contribution types; the audit evaluates each type's bar. (Applies to seeds and
  to write-ups for others; theory items use Types 3/4.)
- **Don't formalize known results.** Use `axiom` with citation.
- **Name things last.** Don't name until you've checked the literature.
- **Park honestly.** If no type's bar is cleared, stop. Don't rescue
  with framing or by switching to a more permissive type.
- **Sharpen honestly.** Refining an open question is not a way to keep
  a dead one alive. Both guardrail conditions must hold (see lifecycle).
- **Verify LLM proofs independently.** Lean or manual check only.
- **Principled method before ad-hoc fix (adopted 2026-11-05).** For any methodological problem (inference, calibration,
  estimation, testing at a boundary, multiple testing, resampling under dependence), first search the literature,
  cross-field, for the established method and read it. Only then design. Invented fixes are a last resort, and must say
  which established method was checked and why it doesn't apply. (Origin: ad-hoc calibrations of the V_G test failed
  twice; the problem was textbook non-differentiable-functional / moment-inequality inference, Fang–Santos and Andrews–Soares.)
- **Compute, explain, relocate (adopted 2026-11-13).** A probe is a three-beat cycle, and all three beats are the work:
  1. *Before running:* check the probe can discriminate. Grep the Lean lemmas and the notes for a result that
     forces the outcome; check the test sizes are not degenerate (the object of interest needs room: a 3×3×3 grid
     cannot coarsen a cyclic order; a grid with a two-valued coordinate is the easy case); write down a prior guess.
  2. *After running:* before counting the result as evidence, try to explain it by hand. If a short argument explains
     it, the computation only covered the easy region. Say so plainly and withdraw it as evidence for the general case.
  3. *Relocate:* restate the open question as the smallest case the hand argument does not reach, and aim the next
     probe there.
  This is the healthy route, not a failure: the hand work is what locates the real question. (Origin: three gates in a
  row were forced in advance: P-stack 2026-11-07 by `box_of_mem`; the factoring gate 2026-11-10 by grid size; the
  four-quantities gate 2026-11-13 because every size run had a two-valued coordinate.)
- **Horizon: step back and orient (adopted 2026-11-13).** Crank-turning runs in bounded batches. Declare the batch
  before starting it; while it runs, open no new shapes or questions (write tempting ones down for the step-back).
  Step back at the FIRST of:
  - the declared batch is complete;
  - about five cranks since the last orientation;
  - a reversal, or a result that redraws the map;
  - three results in a row that came from the machine with no hand understanding on the user's side;
  - the user says they are lost, or simply wants to.
  **Orienting** is short and in plain words: (1) what we now believe, in five sentences or fewer; (2) bearing on the
  question, through WHY.md's four questions; (3) a *pull check*: for each open item, does it serve what lights the
  fire, or is it merely the next thing the machine can do? (4) choose: continue this dial, turn another, do the
  own-words pass, or pause. An owed own-words pass is taken up at the step-back before more is built on top.
- **Verify reversals before propagating them (adopted 2026-10-27).** When an audit
  overturns a recorded verdict, first run an independent check (a fresh agent,
  hostile to both sides, quoting the exact statements) and write it to
  `*_REVERSAL_CHECK.md`. Only when it is CONFIRMED, update every place that asserts
  the old verdict: CLAUDE.md, the dated addendum in `program_overview.md`, the
  collection taxonomy and `taxonomies_index.json` row, a banner on the old verdict
  file, dependent docs (grep for the claims themselves, not just the label), and
  memory. (The clause "never edit the paper text itself for a reversal; list fixes in `KNOWN_ISSUES.md`" was dropped by
  the user on 2026-11-22.)
  **Propagation step (adopted 2026-11-04):** the list of places to update comes from a
  fresh agent's manual inventory (file:line, MUST-UPDATE / SHOULD-NOTE / MENTION-ONLY,
  searching synonyms and the mathematics, not only labels). `tools/cascade.py impact`
  is NOT the authority: tested twice out-of-sample, it equals a label grep unless edges
  are declared (`notes/programme/decision_graph_TEST.md`). Keep
  `notes/programme/decision_graph.json` only for foundational definitions and strategic
  decisions whose dependents are implicit, and run `tools/cascade.py check` as a lint
  (justification cycles, dangling ids).
- **Library access.** The user's SFU library session works in the browser
  (Claude in Chrome): proxy hosts such as `link-springer-com.proxy.lib.sfu.ca`,
  `onlinelibrary-wiley-com.proxy.lib.sfu.ca`; AMS back issues are free. Save PDFs
  through the browser, then shelve and index them. Never enter credentials, never
  spoof a user agent, never complete a CAPTCHA (ScienceDirect shows one: ask the
  user to download).
- **Search the shelf before the web.** `notes/literature_review/literature/`
  holds the PDF library. Its tracked index is
  `notes/literature_review/literature/SHELF_INDEX.json` (citation, what it
  proves, read level, programme links, by-question map). Grep **that index and
  every `*_taxonomy.json` (`owned_regions`)** FIRST for any author or result,
  then the read-trail in `*_byhand_read.md`, `*_SOURCE_CHECK_*.md` and
  `czech_school_prior_art_*.md`. Do this before a web search, and before calling
  anything a new lead. Every PDF saved to the shelf gets an index entry in the
  same commit. On 2026-10-20 Dravecký–Šipoš Ex. 6 and the Gudder additivity
  region were "rediscovered" although both were already in the taxonomy. On 2026-08-31 two papers were announced as unread leads that were both
  already in the library with primary-source verdicts recorded.
- **Check prior art before calling a result a contribution.** A statement can be
  correct, machine-checked, and still be a gate the programme already applies
  informally. `czech_school_prior_art_sigma_essential.md` and the bounds hub
  record which regimes are already known-excluded.

## Skill: `/audit` (`~/.claude/skills/audit/`, user level since 2026-11-22)

Research audit with mode argument. Gates the pipeline at Phase 2
and Phase 7. Evaluates theorem novelty, applied utility, and/or
contribution type bars.

| Invocation | What it does |
|------------|-------------|
| `/audit pure [target]` | Skeptical novelty audit (hostile referee) |
| `/audit applied [target]` | Applied utility assessment (practitioner test) |
| `/audit both [target]` | Pure + applied, cross-referenced |
| `/audit full [target]` | All contribution types evaluated against per-type bars |

The skill runs in a forked context (opus, with web search) so
audit results don't flood the main conversation. It has
`disable-model-invocation: true`: run it as an opus Agent given the skill text.

**v2.1 (calibrated 2026-10-26/27 against community verdicts; live).** Every audit
reports two things: the **programme bar** (unchanged, deliberately strict) and a
**referee estimate** (ACCEPT-LIKELY / BORDERLINE / REJECT-LIKELY + venue class),
which counts new theorems, better proofs within a field, frameworks that yield a
new statement, and exposition that adds organisation or reach. Caps: novelty
UNCLEAR ⇒ at most BORDERLINE; ACCEPT-LIKELY on a new theorem or proof needs the
nearest prior work read beyond abstract; an uncredited owner in print ⇒
REJECT-LIKELY. A BORDERLINE produced only by a cap means "read the named source
first", not "weak". Taxonomy entries get the entry-level mode (pure + Types 3/4,
no referee estimate; NOVEL needs the nearest neighbour read past abstract).
`.claude/` is gitignored: the tracked copy of the skill is
`notes/programme/audit_benchmark/AUDIT_SKILL_tracked_copy.md` (keep them identical).
Calibration data and method: `notes/programme/audit_benchmark/` (blind sandboxes,
"as-of" submission dates, dev/test split; results in
`calibration_v2_2026-10-26/RESULTS.md`).

## Custom agents (`~/.claude/agents/`, user level since 2026-11-22)

Six specialized agents for non-audit advisory and review:

| Agent | Role | When |
|-------|------|------|
| `literature-scout` | "Find everything under every name." | Phase 2, ad hoc |
| `devils-advocate` | "Argue against this before I commit." | Phase 2/4 gates |
| `thesis-advisor` | "Persist or pivot? Right problem?" | Any checkpoint |
| `editorial-pass` | "Apply the 16 editorial rules." | Phase 6 |
| `lean-reviewer` | "Debug Lean, find Mathlib APIs." | Phase 5 |
| `repo-hygiene` | "Orphans, stale refs, structural issues." | Periodic / after reorg |

Each agent has its own system prompt with detailed instructions. If a custom
agent type is not available in a session, run a `general-purpose` agent with the
role brief (and the agent file's text) instead.

Run `repo-hygiene` periodically (after major reorganizations,
before commits that touch many files, or when the repo feels
cluttered) to catch orphaned files, stale cross-references,
and structural drift.

## Memory hygiene (the auto-memory at `~/.claude/.../memory/`)

The memory dir has a **hot path** (`MEMORY.md`, loaded into context
every session) and a **cold path** (topic files, loaded on demand).
Keep the hot path tiny; let the cold path hold detail. The failure
mode to prevent: appending a session log to the `MEMORY.md` index
line each session — paid on every startup, forever.

**Rules:**
- **`MEMORY.md` entry = one line: title + one-sentence current-status
  hook + pointer.** Hard target ~200 chars (the flagship active-thread
  entry may run ~400). NEVER a per-session log, NEVER a proof, NEVER a
  paragraph. If you're tempted, the content goes in the topic file.
- **Per-session detail lives ONLY in the topic file**, appended as a
  dated block. The index entry's hook gets *updated in place* to the
  new current status — it does not grow.
- **Preserve actionable specifics in the hook** (a citation gap, a
  file/line to fix, an open sub-question) — those are easy to lose and
  cheap to keep. Drop re-derivable narrative.
- **Topic-file cap ~40 KB.** Past that, `Read` truncates (~25 K tokens)
  and the file stops being usable whole. When a running log exceeds it,
  collapse the *oldest* sessions into a short "settled facts" summary
  at the top and keep recent sessions verbatim — ask first, since this
  discards reasoning-trail detail.
- **Before trimming index prose, verify the pointed-to file holds the
  detail** (it usually duplicates the index — then trimming loses
  nothing). Update the topic file's frontmatter `description` when the
  thread's status changes, so recall still matches.
- **Periodic check:** when `MEMORY.md` nears its size limit, scan for
  the longest lines (`awk '{print length": "NR}' MEMORY.md | sort -rn`)
  and collapse the offenders — they are almost always leaked session
  logs.

## Tool stacking discipline

- **LLM:** literature search, drafting, editorial, Lean debugging
- **Lean:** ground truth for correctness
- **Human:** mathematical architecture, proof strategy, judgment
- Never skip the Lean step for novel results
- Never trust an LLM proof without independent verification

## Compute constraints (laptop; kernel panic 2026-10-17)

The machine is a laptop with limited RAM and swap. On 2026-10-17 a memory blow-up
caused a watchdog kernel panic: `scipy.linalg.null_space` on a 46,656-row matrix
allocated about 17 GB for the full SVD, while other hunts were also running.
- **Estimate memory before running.** Dense m×n float64 takes 8mn bytes. A full SVD
  also allocates m×m. Cap any single job at about 2 GB.
- **No full SVD or `null_space` on tall matrices.** Use sparse matrices
  (`scipy.sparse`), exact rank over a prime field, or deduplicate the rows first.
- **One heavy job at a time.** No parallel hunts locally. Long or many-process
  runs go to the tower, after asking the user.
- **Grow box or threshold sizes one step at a time**, checking the time and memory
  of the previous step first. Stop at the smallest size that answers the question.
- **Lean is the exception.** A Mathlib-importing Lean compile of
  `TriangleCyclic.lean` peaks at 2.2–3.8 GB (measured 2026-10-17). That is expected: run
  one compile at a time and nothing heavy alongside it.
- **Use `ulimit -v` or a timeout** on exploratory scripts, so that runaway jobs die
  instead of freezing the machine.

## Lean as verification

Zero-sorry Lean proofs are the ground truth for novel results.
Prioritize closing sorrys on **novel** results. Classical
infrastructure sorrys can remain honestly documented.

### Statement audit (adopted 2026-11-25)

**Amended 2026-12-03.** User: "Let's remove the statement cards from our workflow. It's not really working for me."
Dropped from the default workflow: item 2 (a card per cited declaration, and the user's read of it), item 6 (pins of
the card text), item 10 (cold pre-read of cards) and item 11 (blind second formalisation). Kept: items 1, 3, 4 and 5.
What item 2's card held moves into the Lean file's header: for each theorem, the claim it backs, what it covers and
what it does not. Item 5's guards go in the two-line form (`#guard_msgs in`, then `#print axioms Name` on the next
line): under the lakefile's linter set the one-line form fails. Items 7–9 stay available for a new definition.
The text below is kept as the record of the method as adopted.

**A Lean check verifies the Lean statement, not the claim.** Lean shows that a proof proves a formal
statement. It does not show that the statement, or a definition under it, says what the sentence citing it
says. A compiled file is therefore not evidence for a claim until the statement has been read against it.
(Motivation: arXiv 2610.08144; this repo's own σ-essential `Psi` drift, `SIGMA_ESSENTIAL_REVERSAL_CHECK.md`
row D. First run, with what each check found: the identification note's `README.md`, 2026-11-25, and its
`notes/STATEMENT_AUDIT_2026-11-25.md`.)

Before a Lean result is cited as formalised, in a paper, a note or a status file:

1. **Every cited name resolves.** `#check @Name` for each cited declaration, in a file that is compiled.
   (First run: 5 of 26 citations did not.)
2. **A card per cited declaration:** the citing sentence, the Lean statement verbatim, **every project
   definition the statement unfolds to** (`#statement_closure Name`, in `QuerySystem/StatementClosure.lean`),
   a symbol map, what the statement does not cover. **The user reads the card.** That read is the audit;
   nothing else substitutes for it, and the LLM does not record it as done. A proved theorem says only what
   its definitions say: the reader must read "the definitions used hereditarily in stating the formal
   theorem" (Pollack 1998; so also Adams 2016 §3.1.2 and the Lean reference, "Validating Proofs"; all three
   read at the source by the scout). The `Psi` drift was in two definitions.
3. **Totalised operations in the statement.** List each one present and the hypothesis that excludes it:
   division by zero, ℕ subtraction, `√` and `log` on bad inputs, `sInf`/`sSup`, `fderiv`/`deriv` of a
   non-differentiable function (0), integral of a non-integrable function (0), inverse of a singular
   matrix (0), coercions, implicit typeclass assumptions.
4. **Unused hypotheses.** Read the linter's "unused variable" warnings in the build log. A hypothesis the
   proof never uses is either unnecessary or is being satisfied by a default value.
5. **Axioms as a failing test:** `#guard_msgs in #print axioms Name` with the expected line, so that a
   `sorry` or a project axiom in any dependency breaks the build.
6. **Pins (added 2026-11-25, second run).** A generated file pins, with `#guard_msgs`, the printed text of
   each cited statement, of each project definition under it, and of the list of those definitions
   (`StatementPinsReductionNote.lean` is the pattern). When a pin fails, the cards built from that text are
   stale and the read is void until redone. Generate the text with the project's build options
   (`lake env lean -Dpp.unicode.fun=true …`, or from the build's own output): Lean prints differently
   without them, and the first generated file failed for that reason.

Where a new definition, a hand-expanded formula or a flagged hypothesis is involved, also:

7. **An instance through Mathlib's own objects** (matrix inverse, `Tendsto`, integral), proved to agree with
   the hand-written form; and for a definition, one example and one non-example.
8. **Hypothesis mutation, proved.** For a hypothesis that carries meaning: either a proved counterexample to
   the statement without it, or a proved variant without it and the reason it survives. "The proof does not
   use h" (item 4) and "the statement is true without h" are different facts.
9. **A witness** that the hypotheses hold together.

Two further steps, tested 2026-11-25 (second run; record in the identification note's `README.md` and
`notes/statement_audit_methods_2026-11-25/`):

10. **A cold pre-read of the cards** by an agent that did not write the Lean and sees only the cards.
    It is a screen, not the audit. In the test two such readers each named 5 of 5 planted differences
    (weakened conclusion, narrowed type, specialised case, a changed definition) and one raised a
    low-confidence flag on a clean card. The test hit its ceiling, so it gives no miss rate; the one
    natural gap of a kind no plant imitated was noted by one reader without a grade and not raised by
    the other. Show the user the pre-read after their
    own read, or with their knowledge, never in place of it.
11. **For a result the user intends to stand on: a blind second formalisation.** An agent of another model
    formalises the paper's sentence from the paper's text alone (footnotes and Lean names removed). The two
    are then compared **by proof at the level of the definitions**, with the hypothesis lists set side by
    side. Do not compare the theorems: two proved theorems are always equivalent as propositions, and a
    proof of equivalence can succeed without using either. (Equivalence by proof as a faithfulness check is
    BEq, Liu et al., ICLR 2025, read at the source by the scout; that weakness of it is reported in
    arXiv 2610.32919, which the scout read through a fetched copy.) In the test the comparison proved the step from the paper's own
    definition to the existing Lean's rendering of it (already noted on the card, until then only read),
    and against a planted definition it failed exactly where the plant was. Cost in the test: one agent run of about 67,000 tokens and a 95-line comparison.

Rules of use:
- The checks live in one Lean file per audited source, under `QuerySystem/` so the build covers it
  (`StatementAuditReductionNote.lean` is the pattern). It proves nothing new and says so.
- **A check that prints nothing has not run.** The compile log must show the `#check` lines. (In the first
  run a "pass" was a command that never started.)
- Passing the mechanical items does not show faithfulness: an unfaithful statement can be true and
  consistent (the `Psi` drift was a proved statement of a different claim). Back-translation by an LLM is
  not a check (arXiv 2610.08144, Remark 3.5). Automatic probes of the statement alone (counterexample
  search, vacuity, drop-one-hypothesis) flagged few of the unfaithful statements in the one study found:
  recall 0.049 to 0.081 at precision 0.96 to 0.88, strict and broad reading (ProofPatch, arXiv 2611.01357,
  §7.3 and Table 2; read by the scout through a fetched copy, not by us).
- Seeded errors (planting known differences and counting catches) are not adopted as a measure of the
  audit: the scout found no study showing they predict the miss rate on natural errors, and our one trial
  hit its ceiling. A sealed seeded set may be offered to the user as practice.
- `lake env lean File.lean` does not apply the options in `lakefile.toml`. The check of record is
  `lake build`.
- Lean names stay frozen: a statement that turns out weaker than its name gets a companion theorem, not a
  rename.
- Grades for findings: W (the sentence asserts what Lean does not establish, and it matters), C (Lean is a
  special case and the sentence does not say so), N (a name or citation overstates or does not resolve),
  J (the statement survives without a hypothesis only through a totalised operation).

## Repository structure

```
.claude/
  agents/             ← 6 custom agents + 1 skill (/audit)
  skills/             ← /audit (pure, applied, or both)

papers/
  reconstruction/     ← ACTIVE flagship (skeleton + notes/ hubs + oracles/)
  sigma_essential/    ← Ψ witness paper (machine-checked; dissemination-ready)
  (spine/ moved 2026-11-22 → ~/Research/Philosophy/spine/)
  paper_i/            ← Synthesis (audited, parked)
  (paper_ii/ moved 2026-11-22 → ~/Research/Philosophy/distributivity-and-realism/; PARKED 2026-10-27)
  archive/            ← Withdrawn/canned/dead papers

formalization/
  QuerySystem/        ← Lean 4 / Mathlib

notes/
  taxonomies_index.json ← Zoom-out registry (load FIRST)
  open_questions/     ← Precise, open, dormant (re-audit on new input)
  covered_leads/      ← Known results + dead leads (reference)
  unsorted/           ← Needs individual assessment (Tier 3)
  knowledge_map/      ← Research control panel
  reading_directions/ ← Guided reading with questions
  literature_review/  ← LaTeX lit review + PDF library
  conceptual_sketches/← Informal exploratory sketches
  programme/          ← program_overview + frontier_map + shovel_plan
  archive/            ← Dead ends and superseded

archive/              ← Pre-programme material (articles, thesis,
                        superseded drafts, phase 1–3 artifacts)
```

**2026-11-22, per-field layout.** Material that belongs to other fields was moved out of this repository, with history,
into projects of their own (index: `~/Research/README.md`): the ecology stream of `views_across_records/` and its
scripts → `~/Research/Ecology/synchrony-common-causes/`; `neuro_critical/` and its scripts →
`~/Research/Neuroscience/neuro-critical/`; `papers/paper_ii/` → `~/Research/Philosophy/distributivity-and-realism/`;
`papers/spine/` → `~/Research/Philosophy/spine/`. The Lean project, the literature shelf, `WHY.md` and the taxonomies
stay here and are pointed to from those projects. The agents and the `/audit` skill moved to user level
(`~/.claude/agents/`, `~/.claude/skills/audit/`) so that every research project can use them; rules common to all the
research now load from `~/Research/CLAUDE.md`. The tree above predates this and several earlier status changes.
