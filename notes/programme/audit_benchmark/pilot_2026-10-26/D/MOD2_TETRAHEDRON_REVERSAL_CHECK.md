reviewed: false

# Reversal check: the mod-2 tetrahedron example in AUDIT.md

Date: 2026-12-03. Fresh hostile check. Target: `AUDIT.md` line 38, paragraph "Correctness flag on the seed as stated".

## 1. The claim, quoted

> Binary values do suffice for the tetrahedron boundary {abc, abd, acd, bcd} ⟦HAND⟧: put uniform laws of even parity
> on three faces and odd parity on the fourth. All pair marginals are uniform, so the laws agree, but summing the four
> face constraints gives 0 ≡ 1 (mod 2).

Implied conclusion: no joint law on {0,1}⁴ has these four face marginals.

## 2. The challenge

Each vertex lies in three of the four faces. Summing the four face constraints gives 3(a+b+c+d) ≡ 0+0+0+1, so
a+b+c+d ≡ 1 (mod 2). That is satisfiable. The sum argument would not prove non-existence.

## 3. Defeat conditions (written 2026-12-03, before any computation)

Face laws: μ_abc, μ_abd, μ_acd uniform (1/4 each) on the four even-parity triples; μ_bcd uniform on the four odd-parity
triples.

- **The argument as written is defeated** if the GF(2) system a+b+c=0, a+b+d=0, a+c+d=0, b+c+d=1 has at least one
  solution in {0,1}⁴. (Then the constraints do not sum to 0 ≡ 1, and no contradiction follows from summing.)
- **The conclusion (no joint law) is defeated** if the LP "find p ≥ 0 on {0,1}⁴, Σp = 1, with the four face marginals
  equal to μ_abc, μ_abd, μ_acd, μ_bcd" is feasible, checked in exact rational arithmetic.
- **The pairwise-agreement premise is defeated** if any of the six pair marginals computed from two different faces
  differ, or are not uniform.
- Prior (before computing): by hand the incidence matrix J−I (4×4) squares to I mod 2, so the GF(2) system has exactly
  one solution; I expect the argument to be defeated and the conclusion to survive (support of any joint lies on one
  point, whose marginals are point masses, not uniform). Expected verdict: ARGUMENT WRONG, CONCLUSION CORRECT.

## 4. Computation and results

Scripts: `/Users/pmahon/.claude/jobs/898b1db8/tmp/framework_check/mod2_tetra.py` and `mod3_tetra.py`. Exhaustive over
{0,1}⁴ (16 points) and (ℤ/3)⁴ (81 points). Exact rational arithmetic (`fractions`); scipy HiGHS as an independent
second route for the LP. Each run under 1 s. Run 2026-12-03.

| Check | Result |
|---|---|
| Coefficient of each vertex in the sum of the four face constraints | 3 for each of a, b, c, d; right-hand side 0+0+0+1 = 1 |
| Solutions in {0,1}⁴ of the GF(2) system | exactly one: (a,b,c,d) = (0,1,1,1) |
| Six pair marginals, each computed from both faces containing the pair | all uniform (1/4 each) and equal: pairwise consistent |
| Points of {0,1}⁴ whose four face restrictions all lie in the face supports | only (0,1,1,1) |
| Equalities restricted to that support, Gaussian elimination over ℚ (same idea as the hand proof) | inconsistent, so infeasible |
| scipy `linprog` (HiGHS, floating point) over all 16 points, with Σp = 1 | status 2, infeasible |
| Exact Farkas certificate over all 16 points, in `Fraction`s: y = −1 on row (abc, 000), +1 on (bcd, 000), +1 on (abd, 001) | min over points of (yᵀA) = 0, yᵀb = −1/4: valid, so infeasible |
| Same shape over ℤ/3: three faces "sum ≡ 0", one face "sum ≡ 1" | no solution in (ℤ/3)⁴; pair marginals uniform on (ℤ/3)² |

Against the defeat conditions:
- The GF(2) system has a solution. **The argument as written is defeated.** Summing gives a+b+c+d ≡ 1 (mod 2), not
  0 ≡ 1. The challenge's arithmetic is right; the claim's is wrong.
- The LP is infeasible by all three routes (support-restricted exact, floating HiGHS, exact Farkas certificate over all
  16 points). **The conclusion survives.** No joint law exists.
- Pairwise agreement holds. **The premise survives.**
- The prior was confirmed on all three counts.

## 5. Hand proof (corrected) ⟦HAND⟧

Every item in this section is LLM hand mathematics. What the scripts confirm: the unique GF(2) solution and the vertex
coefficients 3 (`mod2_tetra.py`, first two outputs); the single support-allowed point and infeasibility (later
outputs); the mod-3 statements (`mod3_tetra.py`). The identity (J − I)² ≡ I and the contextuality classification are
⟦HAND⟧ only, though the first is implied by the computed uniqueness.

Shortest version (the Farkas certificate read in words). μ_abc puts 1/4 on abc = 000. A joint would have to put that
mass on 0000 or 0001. μ_bcd gives bcd = 000 probability 0 (it is even), which excludes 0000. μ_abd gives abd = 001
probability 0 (it is odd), which excludes 0001. Contradiction. ∎

Longer version, showing the structure. Suppose a joint law P on {0,1}⁴ has the four face laws as marginals. Each face law gives its parity constraint with
probability 1, so all four hold P-almost surely.
- abc even and abd even give c = d.
- abc even and acd even give b = d.
- So b = c = d. Then bcd odd forces b = c = d = 1, and abc even forces a = 0.

So P is the point mass at (0,1,1,1). Its bcd-marginal is the point mass at (1,1,1). But μ_bcd puts 1/4 on (1,0,0).
Contradiction. ∎

In linear-algebra terms: the face–vertex incidence matrix is J − I (4×4), and (J − I)² = 2J + I ≡ I (mod 2). So it is
invertible over GF(2), and any parity assignment on the four faces has exactly one solution. No parity assignment gives
0 ≡ 1. The obstruction is not that the constraints are inconsistent. It is that they pin down a single point, while the
face laws are spread over four.

Scope note. In Abramsky–Brandenburger terms the mod-2 example is logically (possibilistically) contextual: a global
assignment consistent with all supports exists, (0,1,1,1), but most local outcomes do not extend to one. It is not
strongly contextual, which is what "0 ≡ 1" would have shown. The summing argument does work with modulus 3: each vertex
lies in three faces, so the sum of the four constraints reads 3(a+b+c+d) ≡ 1 (mod 3), whose left side is 0. The
computation confirms no solution in (ℤ/3)⁴, with all pair marginals uniform. This is consistent with
the paragraph's own remark that the Tseitin-style modulus depends on the hyperedge structure.

## 6. Verdict

**ARGUMENT WRONG, CONCLUSION CORRECT.**

- The arithmetic "summing the four face constraints gives 0 ≡ 1 (mod 2)" is wrong. Each vertex lies in three faces,
  so the sum is a+b+c+d ≡ 1, which is satisfiable.
- The example itself is valid: the four laws agree pairwise and no joint law on {0,1}⁴ exists (exact LP, two routes;
  short hand proof above). "Binary values suffice for the tetrahedron boundary" stands.

Rest of the paragraph (line 38), not re-audited, only checked for dependence on the faulty step:
- Singleton-value-set point: independent of the example. Unaffected.
- "Only if" fix (quantify over all finite value sets): independent. Unaffected.
- "|value set| ≥ 2 fix is ⟦HAND — unverified⟧ in general": unaffected. The tetrahedron example is still a valid binary
  instance.
- Atserias–Kolaitis remark (modulus d ≥ 2 depending on hyperedge structure): not contradicted. The tetrahedron shows
  why: the naive sum argument needs modulus 3 here, while binary values need the different, support-based argument.
  This check did not verify the Atserias–Kolaitis statement against the source.
- Line 52 ("incorrect for fixed small (e.g. singleton) value sets") does not use the example. Unaffected.

## 7. Proposed minimal repair to AUDIT.md (not applied)

Line 38, old:

> All pair marginals are uniform, so the laws agree, but summing the four face constraints gives 0 ≡ 1 (mod 2).

New:

> All pair marginals are uniform, so the laws agree. But a joint law would satisfy all four parity constraints almost
> surely, and these force (a,b,c,d) = (0,1,1,1), so its face marginals would be point masses, not uniform. (Summing the
> constraints gives a+b+c+d ≡ 1, not a contradiction: each vertex lies in three faces.) Checked 2026-12-03,
> `MOD2_TETRAHEDRON_REVERSAL_CHECK.md`.

The ⟦HAND⟧ tag before the example can stay, with the pointer to this file as its check.
