"""Robinov kriterijum u kutiji (Robin 1984: RH ⇔ σ(n) < e^γ · n · ln ln n za svako n > 5040).
Pitanje Srećkovo (video sa Facebook-a), kod Claude.
1) Sito zbira delilaca σ(n) do N, broj prelazaka linije, najbliži posle 5040, šampioni (rekordi σ(n)/n).
2) Celobrojni sertifikati za Lean (Robin.lean): granice za ln ln n bez realnih brojeva.
Potrebno: pip install numpy mpmath"""
import sys, math, numpy as np, mpmath
N = int(sys.argv[1]) if len(sys.argv) > 1 else 10_000_000
EG = math.exp(0.5772156649015329)                      # e^γ = 1,7810724…
s = np.zeros(N + 1, dtype=np.int64)
for d in range(1, N // 2 + 1):                        # sito: d doprinosi svakom svom umnošku
    s[2*d::d] += d
s += np.arange(N + 1)                                 # i sam broj
n = np.arange(3, N + 1); r = s[3:] / (n * np.log(np.log(n)))
preko = n[r >= EG]
print(f"do {N:,}: prelazaka linije e^γ = {EG:.6f}: {len(preko)}, poslednji {preko[-1]}")
print("prelazi:", list(preko))
m = n > 5040; i = np.argmax(r[m]); print(f"najbliži posle 5040: {n[m][i]} sa {r[m][i]:.6f} (ispod za {EG - r[m][i]:.6f})")
# šampioni: rekordi σ(n)/n (superobilni brojevi)
q = s[1:] / np.arange(1, N + 1); rek = np.flatnonzero(q > np.maximum.accumulate(np.r_[0, q[:-1]])) + 1
print("šampioni posle 5040 i koliko su ispod linije:")
for k in rek[rek > 5040]:
    print(f"  {k:>10,}  {EG - s[k]/(k*math.log(math.log(k))):.6f}")
# strogo: za one blizu linije proveri sa 50 cifara
mpmath.mp.dps = 50; EGm = mpmath.exp(mpmath.euler)
for k in list(n[m][np.argsort(-r[m])[:5]]):
    print(f"  provera 50 cifara: {k}: razlika {mpmath.nstr(EGm - s[k]/(k*mpmath.log(mpmath.log(k))), 8)} > 0")

# 3) Šampioni do ogromnih brojeva (kolosalno obilni brojevi, Alaoglu–Erdős): grade se od prostih,
#    pa n ne mora da se ispiše — dovoljno je log n i σ(n)/n kao proizvod po prostima.
P = 3_000_000
sit = np.ones(P + 1, bool); sit[:2] = False
for i in range(2, int(P**.5) + 1):
    if sit[i]: sit[i*i::i] = False
pr = np.flatnonzero(sit).astype(float)
print("kolosalno obilni šampioni (cifre broja n, koliko su ispod linije):")
for x in [30, 300, 3_000, 30_000, 300_000, 3_000_000]:
    eps = math.log1p(1/x) / math.log(x)
    p = pr[pr <= x]
    k = np.floor(np.log((p**(1+eps) - 1) / (p**eps - 1)) / np.log(p)) - 1
    p, k = p[k > 0], k[k > 0]
    logn = float(np.sum(k * np.log(p)))
    logsig = float(np.sum(np.log1p(-p**(-(k+1))) - np.log1p(-1/p)))
    print(f"  {logn/math.log(10):>14,.0f} cifara   ispod za {EG - math.exp(logsig)/math.log(logn):.6f}")
