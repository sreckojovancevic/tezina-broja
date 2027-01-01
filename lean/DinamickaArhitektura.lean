/-
  Dinamička arhitektura (1. jan 2027). Ideja Srećkova, Lean Claude.

  Fiksna kutija: sve razlike unutra mogu samo da kruže (`ponavljanje`, `kruzi`).
  Nacrt koji stalno raste: kutije B₀ ⊂ B₁ ⊂ B₂ ⊂ …, gde je svaka konačna.
  `Arhitektura.lean` je dokazala da beskonačno mnogo novog TRAŽI rast.
  Ovde je obrnuti smer i invarijanta:
    * rast je i DOVOLJAN: ako kapaciteti strogo rastu, postoji proces koji
      zauvek daje nova stanja, a u svakom trenutku ostaje u svojoj kutiji;
    * svaka faza je i dalje kutija: proces zarobljen u jednoj fazi mora da ponovi stanje;
    * nijedna faza ne sadrži sve: uvek postoji stanje koje tek sledeća faza ima;
    * kapaciteti nemaju gornju granicu, a nijedan trenutak nije beskonačan.
  Invarijanta nije veličina, nego kutijastost: u svakom trenutku konačno i samo sebi granica,
  a niz trenutaka bez kraja (Aristotelova potencijalna beskonačnost).
-/
import Princip
import Arhitektura

namespace Princip

/-- Strog rast kapaciteta: svaka faza je veća od prethodne. -/
def StrogRast (kap : Nat → Nat) : Prop := ∀ k, kap k < kap (k + 1)

/-- Uz strog rast i nepraznu početnu kutiju, faza t ima više od t stanja. -/
theorem kap_vece (kap : Nat → Nat) (h0 : 0 < kap 0) (hr : StrogRast kap) :
    ∀ t, t < kap t := by
  intro t
  induction t with
  | zero => exact h0
  | succ n ih => have := hr n; omega

/-- **Rast je dovoljan:** postoji proces koji zauvek daje nova stanja,
    a u svakom trenutku t ostaje u kutiji faze t. -/
theorem rast_omogucava_novo (kap : Nat → Nat) (h0 : 0 < kap 0) (hr : StrogRast kap) :
    ∃ s : Nat → Nat, (∀ t, s t < kap t) ∧ (∀ i j, i < j → s i ≠ s j) :=
  ⟨id, fun t => kap_vece kap h0 hr t, fun i j hij => by simp; omega⟩

/-- **Svaka faza je kutija:** proces zarobljen u jednoj fazi mora da ponovi stanje
    (a posle toga kruži, teorema `kruzi`). -/
theorem unutar_faze_ponavlja (kap : Nat → Nat) (k : Nat) (f : Nat → Nat) (x : Nat)
    (hK : ∀ t, iter f t x < kap k) :
    ∃ i j, i < j ∧ j ≤ kap k ∧ iter f i x = iter f j x :=
  ponavljanje (kap k) f x hK

/-- **Nijedna faza ne sadrži sve:** stanje kap k nije u fazi k, a jeste u fazi k + 1. -/
theorem nijedna_faza_sve (kap : Nat → Nat) (hr : StrogRast kap) (k : Nat) :
    ∃ s, ¬ s < kap k ∧ s < kap (k + 1) :=
  ⟨kap k, by omega, hr k⟩

/-- **Bez gornje granice:** za svaku granicu M postoji faza veća od nje. -/
theorem bez_granice (kap : Nat → Nat) (h0 : 0 < kap 0) (hr : StrogRast kap) :
    ∀ M, ∃ k, M < kap k :=
  fun M => ⟨M, kap_vece kap h0 hr M⟩

/-- **Dinamička arhitektura**, sve zajedno: beskonačno mnogo novog je moguće ako i samo ako
    kapaciteti nisu ograničeni (smer „samo ako“ je `beskonacno_trazi_rast`), a svaka faza je
    i dalje konačna kutija u kojoj zarobljen proces kruži. -/
theorem dinamicka_arhitektura (kap : Nat → Nat) (h0 : 0 < kap 0) (hr : StrogRast kap) :
    (∃ s : Nat → Nat, (∀ t, s t < kap t) ∧ (∀ i j, i < j → s i ≠ s j)) ∧
    (∀ M, ∃ k, M < kap k) ∧
    (∀ k, ∃ s, ¬ s < kap k ∧ s < kap (k + 1)) ∧
    (∀ k (f : Nat → Nat) x, (∀ t, iter f t x < kap k) →
        ∃ i j, i < j ∧ j ≤ kap k ∧ iter f i x = iter f j x) :=
  ⟨rast_omogucava_novo kap h0 hr, bez_granice kap h0 hr,
   nijedna_faza_sve kap hr, fun k f x hK => unutar_faze_ponavlja kap k f x hK⟩

end Princip
