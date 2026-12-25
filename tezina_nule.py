"""
Težina jedne Rimanove nule: zapis prema računanju, i gde je zid kutije.
Pitanje Srećkovo (25. dec 2026); račun Claude. Samo standardna biblioteka Pythona.

- Pravilo (nula kao matematički objekat) nema težinu.
- Zapis nule u nosaču ima težinu po Landaueru: k·T·ln2 po bitu, m = E/c².
- Računanje jedne nule na visini T košta oko sqrt(T/2pi) operacija (Riman–Zigel)
  ili oko T^(4/13) (Hiari). Ako je svaka operacija nepovratna, i ona ima težinu.
- Lojdova kutija: ceo svemir je mogao da izvede najviše oko 10^120 operacija.
Pokretanje:  python tezina_nule.py
"""
import math

k = 1.380649e-23          # Bolcmanova konstanta, J/K
c = 2.99792458e8          # brzina svetlosti, m/s
T_CMB = 2.725             # temperatura kosmičkog pozadinskog zračenja, K (najpovoljnija)
LOJD = 120                # log10 broja operacija svemira (Lloyd 2002)
ZEMLJA = 5.97e24          # kg

E_bit = k * T_CMB * math.log(2)
m_bit = E_bit / c**2


def zapis(log_visina, decimala=20):
    """Broj bita i masa zapisa nule na visini 10^log_visina, sa datim brojem decimala."""
    cifara = math.floor(log_visina) + 1 + decimala
    bita = cifara * math.log2(10)
    return bita, bita * m_bit


def operacije(log_visina, metod):
    """log10 broja operacija za jednu nulu na visini 10^log_visina."""
    if metod == "RZ":     # Riman–Zigel: sqrt(T / 2pi)
        return 0.5 * (log_visina - math.log10(2 * math.pi))
    return log_visina * 4 / 13   # Hiari: T^(4/13)


def main():
    print(f"Landauer na {T_CMB} K: {E_bit:.3e} J po bitu, {m_bit:.3e} kg po bitu\n")

    print("1) Težina ZAPISA jedne nule (visina + 20 decimala)")
    for lh, ime in [(1.15, "prva nula 14,1347..."), (12, "visina 10^12"), (130, "visina 10^130")]:
        b, m = zapis(lh)
        print(f"   {ime:22s} {b:6.0f} bita   {m:.2e} kg")

    print("\n2) Težina RAČUNANJA jedne nule (svaka operacija nepovratna)")
    for lh in (12, 119, 130):
        for metod, ime in (("Hiari", "Hiari"), ("RZ", "Riman-Zigel")):
            lo = operacije(lh, metod)
            E = 10**lo * E_bit
            m = E / c**2
            dodatak = f"  (~{m / ZEMLJA:.1f} Zemlje)" if m > 1e22 else ""
            u_kutiji = "unutar" if lo < LOJD else "VAN"
            print(f"   10^{lh:<4d} {ime:12s} 10^{lo:5.1f} op.  {E:.2e} J  {m:.2e} kg{dodatak}   [{u_kutiji} Lojdove kutije]")

    print("\n3) Zid kutije za JEDNU nulu (operacije = 10^120)")
    zid_rz = 2 * LOJD + math.log10(2 * math.pi)
    zid_h = LOJD * 13 / 4
    print(f"   Riman-Zigel: visina ~10^{zid_rz:.0f}")
    print(f"   Hiari:       visina ~10^{zid_h:.0f}")

    print("\n4) SVE nule do visine 10^120")
    T = 1e120
    N = T / (2 * math.pi) * math.log(T / (2 * math.pi * math.e))
    print(f"   broj nula ~{N:.1e} > 10^120 operacija: ne mogu se ni izbrojati, a kamoli proveriti")

    print("\nZaključak: pravilo nema težinu; zapis je sitan; put do nule je težak,")
    print("a iza zida jedno računanje traži više nego što svemir ima. Iznad zida")
    print("nula opstaje samo kao pravilo, a proveriti je može samo dokaz.")


if __name__ == "__main__":
    main()
