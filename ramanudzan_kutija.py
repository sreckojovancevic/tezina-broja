"""
Ramanudžan i Kazimir u kutiji: šta preživi svaku granicu sistema.

Pitanje (Srećko): da li Princip ograničene primenljivosti pravila uokviruje
Ramanudžanovo sumiranje 1 + 2 + 3 + ... = -1/12, i da li to stoji i u kvantnoj
mehanici (Kazimirov efekat)?

Pokazuje se numerički (kod: Claude):

1. Zbir 1 + 2 + 3 + ... u konačnoj kutiji veličine N, sa glatkim presekom eta:
       S(N) = sum n * eta(n/N) = C * N^2  - 1/12  + (nestaje kad N raste)
   C zavisi od kutije (oblika preseka), a -1/12 ne zavisi.
   Kontrola: oštar presek (sabiranje do N pa stop) daje N(N+1)/2, bez -1/12.
   Dakle, -1/12 je deo koji ne zavisi od glatkog preseka; oštar zid ga ne vidi.

2. Kazimir u 1D (jedinice hbar = c = 1): modovi između ploča na razmaku a imaju
   frekvencije w_n = n*pi/a. Energija nulte tačke E(a) = 1/2 * sum w_n * eta(w_n/L),
   gde je L fizički presek (iznad njega ploče više nisu ogledala).
       E(a) = (član srazmeran a, zavisi od L)  -  pi / (24 a)
   Član srazmeran a je ista gustina energije kao i spolja, pa ne daje silu.
   Sila dolazi samo od -pi/(24 a), koji ne zavisi ni od L ni od oblika preseka.

Pokretanje:  python ramanudzan_kutija.py
"""
import math


def zbir(eta, N, rep=60):
    """sum_{n>=1} n * eta(n/N), do n = rep*N (dalje je eta zanemarljivo)."""
    return math.fsum(n * eta(n / N) for n in range(1, int(rep * N) + 1))


PRESECI = {
    "eksponencijalni  e^-x": (lambda x: math.exp(-x), 1.0),          # C = int x e^-x = 1
    "Gausov           e^-x^2": (lambda x: math.exp(-x * x), 0.5),     # C = int x e^-x^2 = 1/2
}


def deo_1():
    print("1) Zbir 1 + 2 + 3 + ... u kutiji veličine N")
    print("   S(N) - C*N^2 treba da teži ka -1/12 = %.10f\n" % (-1 / 12))
    for ime, (eta, C) in PRESECI.items():
        print(f"   presek {ime}  (C = {C})")
        for N in (10, 100, 1000):
            ostatak = zbir(eta, N) - C * N * N
            print(f"     N = {N:5d}:  S(N) - C*N^2 = {ostatak:+.10f}")
        print()
    print("   kontrola, oštar zid (saberi do N pa stani):")
    for N in (10, 100, 1000):
        S = N * (N + 1) // 2
        print(f"     N = {N:5d}:  S(N) - N^2/2 = {S - N * N / 2:+.1f}   (raste kao N/2, nema -1/12)")
    print()


def deo_2():
    print("2) Kazimir u 1D (hbar = c = 1): energija modova između ploča na razmaku a")
    print("   E(a) - (član srazmeran a) treba da bude -pi/(24a)\n")
    for ime, (eta, C) in PRESECI.items():
        print(f"   presek {ime}")
        for L in (50.0, 200.0):
            for a in (1.0, 2.0):
                N = a * L / math.pi                      # w_n / L = n / N
                E = 0.5 * (math.pi / a) * zbir(eta, N)
                zapremina = 0.5 * (math.pi / a) * C * N * N   # = C * a * L^2 / (2 pi): srazmerno a
                ostatak = E - zapremina
                print(f"     L = {L:5.0f}, a = {a}:  E - zapreminski deo = {ostatak:+.8f}"
                      f"   -pi/(24a) = {-math.pi / (24 * a):+.8f}")
        print()
    print("   Zapreminski deo raste sa L (i sa a), ali je ista gustina energije kao spolja,")
    print("   pa se poništi. Ostatak ne zavisi ni od L ni od preseka; on daje silu:")
    print("   F = -dE/da = -pi/(24 a^2)  (privlačna).")
    print("   U 3D isti postupak daje zeta(-3) = 1/120 i pritisak -pi^2/(240 a^4).\n")


if __name__ == "__main__":
    deo_1()
    deo_2()
    print("Zaključak: beskonačan zbir nema vrednost kao primena (raste sa kutijom).")
    print("Ono što preživi svaku glatku kutiju je -1/12: to je pravilo, ostalo je kutija.")
