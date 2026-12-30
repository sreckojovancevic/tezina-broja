"""Haos u kutiji: deterministički haos (logistička mapa x → r·x·(1−x), r = 3,99) u kutiji sa
konačno mnogo stanja (float16, float32) mora da uđe u ciklus, kako kažu teoreme `ponavljanje`
i `kruzi` (lean/Princip.lean, lean-mathlib/PrincipOpste.lean). Pitanje Srećkovo, kod Claude.
Potrebno: pip install numpy"""
import numpy as np
for dt in (np.float16, np.float32):
    r, x, vidjeno = dt(3.99), dt(0.123456), {}
    for n in range(10**8):
        k = x.tobytes()
        if k in vidjeno:
            print(f"{dt.__name__}: {2**(8*x.nbytes):,} stanja; ponavljanje posle {n} koraka, ciklus dužine {n - vidjeno[k]}")
            break
        vidjeno[k] = n
        x = dt(r * x * (dt(1) - x))
