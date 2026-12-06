# Batch 2 (2026-12-06), copied from scratch: 3,000 random cone pairs of va_cones.py through the full joint LP.
# Needs the pickle written by `va_cones.py 0 classify` (scratch path below).
import sys, pickle, random
sys.argv = ["va_cones.py", "0", "x"]
exec(open("/Users/pmahon/Research/Mathematics/Resolvent_Framework/notes/open_questions/cyclic_marginal/set_valued_gluing/scripts/va_cones.py").read().split("if len(sys.argv) > 2 and sys.argv[2] == \"classify\"")[0])
short = pickle.load(open("/Users/pmahon/.claude/jobs/898b1db8/tmp/bipyramid/va_short.pkl", "rb"))
S = [i for i, c in short]; rng = random.Random(1); bad = 0; n = 0
for _ in range(3000):
    i = rng.choice(S); j = rng.choice(S) if rng.random() < 0.7 else rng.randrange(len(cones))
    n += 1; bad += lp_pair(cones[i], cones[j]) != 0
print("random pairs (70% short x short):", n, "joint infeasible:", bad)
