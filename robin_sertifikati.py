"""Celobrojni sertifikati za Robin.lean (kod Claude). Bez ln u Lean-u: koristi se samo
eL < e < eH i gL < e^γ < gH (racionalne granice ×10^6) i monotonost eksponencijalne funkcije.
  prelazi:    n^b·M^a ≤ eL^a  (⇒ ln n ≤ a/b),   a^d·M^c ≤ eL^c·b^d  (⇒ ln ln n ≤ c/d),
              σ·M·d ≥ gH·n·c  (⇒ σ > e^γ·n·ln ln n)
  ne prelazi: eH^a ≤ n^b·M^a  (⇒ ln n ≥ a/b),   eH^c·b^d ≤ a^d·M^c  (⇒ ln ln n ≥ c/d),
              σ·M·d < gL·n·c  (⇒ σ < e^γ·n·ln ln n)"""
import math, json
B = D = 10000
EL, EH = 2718281, 2718282      # 2,718281 < e < 2,718282  (× 10^6)
GL, GH = 1781072, 1781073      # 1,781072 < e^γ < 1,781073 (× 10^6)
M = 10**6
def sigma(n): return sum(d + (n//d if d*d != n else 0) for d in range(1, math.isqrt(n)+1) if n % d == 0)
def prelazi(n):
    a = math.ceil(B*math.log(n)/math.log(EL/M)) + 1
    c = math.ceil(D*math.log(a/B)/math.log(EL/M)) + 1
    s = sigma(n)
    assert n**B * M**a <= EL**a and a**D * M**c <= EL**c * B**D and s*M*D >= GH*n*c, n
    return dict(n=n, s=s, a=a, c=c)
def ne_prelazi(n):
    a = math.floor(B*math.log(n)/math.log(EH/M)) - 1
    c = math.floor(D*math.log(a/B)/math.log(EH/M)) - 1
    s = sigma(n)
    assert EH**a <= n**B * M**a and EH**c * B**D <= a**D * M**c and s*M*D < GL*n*c, n
    return dict(n=n, s=s, a=a, c=c)
X = [3,4,5,6,8,9,10,12,16,18,20,24,30,36,48,60,72,84,120,180,240,360,720,840,2520,5040]
Y = [5041, 7560, 10080, 15120, 27720, 55440]
cert = dict(prelazi=[prelazi(n) for n in X], ne_prelazi=[ne_prelazi(n) for n in Y])
json.dump(cert, open("robin_sertifikati.json", "w"), indent=1)
print("svi sertifikati prolaze u Pythonu:", len(X), "+", len(Y))
