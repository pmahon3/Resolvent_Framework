"""Item C, follow-up beyond the registered gamma range (not pre-registered): pair law, Dx known, B = 0 and 0.5,
fixed s = 0.01, 0.1, gamma up to 1e5. Tests the two-term hand model: efficient info per pair -> c s^4 eps^2 with
c = (2 u Dx - B)^2 / (72 Dx^2) once the slow O(eps tau^2) term is negligible (gamma >> 4.4/s at B = 0).
mpmath spot checks at the largest gamma."""
import sys
sys.path.insert(0, "/Users/pmahon/Research/Mathematics/Resolvent_Framework/notes/open_questions/delay_embedding/reduction_mapping/C")
import numpy as np
from pair import eff, th_of, check_mpmath

for B in [0.0, 0.5]:
    c = (2 - B) ** 2 / 72
    for s in [0.01, 0.1]:
        vals = []
        for gm in [320, 1e3, 1e4, 1e5]:
            P = eff(th_of(gm), s / gm, B, [0])[1]
            vals.append(gm * gm * P / s**4)
        print(f'B={B} s={s}: gamma^2 Lperp / s^4 at gamma 320,1e3,1e4,1e5: ' + ' '.join(f'{v:.4e}' for v in vals)
              + f'   hand c = {c:.4e}')
for (gm, s, B) in [(1e5, 0.01, 0.0), (1e5, 0.1, 0.5)]:
    a = eff(th_of(gm), s / gm, B, [0])[1]
    b = check_mpmath(gm, s / gm, B)
    print(f'mpmath gamma={gm:.0e} s={s} B={B}: double {a:.8e} mp {b:.8e} rel {abs(a-b)/abs(b):.1e}')
