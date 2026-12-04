"""Item C, pair law scan: gamma 10..320, tau from 0.01/gamma to 10 (log grid). Slopes, local tau-slopes, crossovers."""
import sys
sys.path.insert(0, "/Users/pmahon/Research/Mathematics/Resolvent_Framework/notes/open_questions/delay_embedding/reduction_mapping/C")
import numpy as np
from pair import eff, th_of

GAMS = [10, 20, 40, 80, 160, 320]
FIT = [40, 80, 160, 320]


def slope(xs, ys):
    return np.polyfit(np.log(xs), np.log(ys), 1)[0]


for B in ([float(b) for b in sys.argv[1].split(",")] if len(sys.argv) > 1 else [0.0, 1.0]):
    print(f'\n===== B = {B} =====')
    # 1. fixed s and fixed tau tables
    print('per pair, Dx known (kappa free): raw L | efficient Lperp | share ; and Lperp per unit time (indep. pairs)')
    rows = {}
    for lab, mk in [('s', lambda gm, x: x / gm), ('tau', lambda gm, x: x)]:
        for x in ([0.01, 0.1, 1.0, 3.0] if lab == 's' else [0.25, 0.5, 1.0, 3.0]):
            Ls, Ps, Ts, Fs = [], [], [], []
            for gm in GAMS:
                tau = mk(gm, x)
                L, P = eff(th_of(gm), tau, B, [0])
                _, F = eff(th_of(gm), tau, B, [0, 1])
                Ls.append(L); Ps.append(P); Ts.append(P / tau); Fs.append(abs(F) / L)
            rows[(lab, x)] = (Ls, Ps, Ts)
            fi = [GAMS.index(g) for g in FIT]
            sl = lambda v: slope(np.array(FIT, float), np.array(v)[fi])
            print(f' fixed {lab}={x:5}: ' + ' '.join(f'{p:9.3e}' for p in Ps)
                  + f' | slopes: L {sl(Ls):+.2f}  Lperp/pair {sl(Ps):+.2f}  Lperp/time {sl(Ts):+.2f}'
                  + f' | share@320 {Ps[-1]/Ls[-1]:.3f} | Dx-free |Lperp|/L max {max(Fs):.1e}')
            if lab == 's':
                print(f'      gamma^2 * Lperp/pair: ' + ' '.join(f'{p*g*g:9.3e}' for p, g in zip(Ps, GAMS))
                      + f'   hand (u^2/18) s^4 = {x**4/18:.3e}')
            else:
                print(f'      gamma^2 * Lperp/pair: ' + ' '.join(f'{p*g*g:9.3e}' for p, g in zip(Ps, GAMS)))
            print(f'      gamma^2 * raw L/pair: ' + ' '.join(f'{p*g*g:9.3e}' for p, g in zip(Ls, GAMS)))
    # 2. tau scan at each gamma: local slope in tau, crossovers
    print('\n tau scan (Lperp per pair, Dx known):')
    for gm in GAMS:
        taus = np.logspace(np.log10(0.01 / gm), 1, 121)
        P = np.array([eff(th_of(gm), t, B, [0])[1] for t in taus])
        lt, lp = np.log(taus), np.log(P)
        loc = np.gradient(lp, lt)
        # crossover 1: local slope falls through 2 (first time, from below tau ~ 1/gamma region)
        i1 = np.where((loc[:-1] >= 2) & (loc[1:] < 2))[0]
        t1 = np.exp(np.interp(2, [loc[i1[0] + 1], loc[i1[0]]], [lt[i1[0] + 1], lt[i1[0]]])) if len(i1) else np.nan
        # crossover 2: maximum of Lperp/tau
        q = lp - lt
        i2 = np.argmax(q)
        t2 = taus[i2]
        sm = loc[taus * gm <= 0.1]
        mid = loc[(taus * gm >= 10) & (taus <= 1.0)]
        mid = mid if len(mid) else np.array([np.nan])
        dips = [taus[i] for i in range(1, len(P) - 1) if P[i] < P[i - 1] and P[i] < P[i + 1]]
        print(f'  gamma={gm:4d}: local tau-slope at s<=0.1 in [{sm.min():.2f},{sm.max():.2f}],'
              f' at s>=10 & tau<=0.5 in [{mid.min():+.2f},{mid.max():+.2f}];'
              f' tau*(slope=2)*gamma = {t1*gm:.2f}; argmax Lperp/tau: gamma*tau* = {t2*gm:.2f}'
              f'; Lperp/pair at tau=10: {P[-1]:.2e} (max {P.max():.2e}); dips at gamma^2*tau = '
              + ', '.join(f'{t*gm*gm:.2f}' for t in dips))
        if gm in (40, 320):
            sel = np.arange(0, 121, 6)
            print('     tau      s=g*tau   Lperp/pair   Lperp/tau   local slope')
            for i in sel:
                print(f'     {taus[i]:9.3e} {taus[i]*gm:9.3e} {P[i]:11.4e} {P[i]/taus[i]:11.4e} {loc[i]:+.2f}')
