"""Item C, delay sequence scan: per-unit-time efficient information about log gamma, gamma 10..320,
tau from 0.01/gamma to 10. Dx known (kappa free) and Dx free (kappa, Dx free)."""
import sys
sys.path.insert(0, "/Users/pmahon/Research/Mathematics/Resolvent_Framework/notes/open_questions/delay_embedding/reduction_mapping/C")
import numpy as np
from seq import eff, th_of

GAMS = [10, 20, 40, 80, 160, 320]
FIT = [40, 80, 160, 320]
fi = [GAMS.index(g) for g in FIT]


def sl(v):
    return np.polyfit(np.log(FIT), np.log(np.array(v)[fi]), 1)[0]


for B in [0.0, 1.0]:
    print(f'\n===== B = {B} =====  (per unit time; Lperp efficient)')
    for lab, mk, xs in [('s', lambda g, x: x / g, [0.01, 0.1, 1.0, 3.0]), ('tau', lambda g, x: x, [0.25, 0.5, 1.0, 3.0])]:
        for x in xs:
            K, F, Ls = [], [], []
            for gm in GAMS:
                L, k = eff(th_of(gm), mk(gm, x), B, [0])
                _, f = eff(th_of(gm), mk(gm, x), B, [0, 1])
                Ls.append(L); K.append(k); F.append(abs(f))
            print(f' fixed {lab}={x:5}: Dx known ' + ' '.join(f'{v:9.3e}' for v in K)
                  + f' | slopes L {sl(Ls):+.2f}, Lperp known {sl(K):+.2f}, Lperp free {sl(F):+.2f}')
            print(f'               Dx free  ' + ' '.join(f'{v:9.3e}' for v in F))
    print(' crossover: tau where Lperp/time falls to half its value at s = 0.01')
    for gm in GAMS:
        taus = np.logspace(np.log10(0.01 / gm), 1, 61)
        for lab, red in [('Dx known', [0]), ('Dx free', [0, 1])]:
            P = np.array([eff(th_of(gm), t, B, red)[1] for t in taus])
            r = P / P[0]
            i = np.where(r < 0.5)[0][0]
            t_half = np.exp(np.interp(np.log(0.5), [np.log(r[i]), np.log(r[i - 1])], [np.log(taus[i]), np.log(taus[i - 1])]))
            print(f'  gamma={gm:4d} {lab:8s}: small-tau gamma*Lperp {gm*P[0]:.4f}; gamma*tau_half = {gm*t_half:.2f};'
                  f' gamma*Lperp at s=1,3,10: {gm*np.interp(np.log(1/gm), np.log(taus), P):.4f},'
                  f' {gm*np.interp(np.log(3/gm), np.log(taus), P):.4f}, {gm*np.interp(np.log(10/gm), np.log(taus), P):.4f}')
