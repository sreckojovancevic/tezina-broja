/-
  B3: neograničen rast kapaciteta omogućava beskonačno novih razlika,
  i to determinističkim procesom (jedno pravilo: naslednik), sa fazama redom
  i zidom koji na svakom prelazu čuva sve razlike.
  Čist Lean 4, bez Mathlib-a.
-/
import Princip
import Arhitektura

namespace Princip

/-- Zbir kapaciteta prvih k faza (gornja granica za svaki od njih). -/
def zbir (kap : Nat → Nat) : Nat → Nat
  | 0 => 0
  | k + 1 => zbir kap k + kap k

theorem kap_le_zbir (kap : Nat → Nat) (i k : Nat) (h : i < k) : kap i ≤ zbir kap k := by
  induction k with
  | zero => omega
  | succ k ih =>
    show kap i ≤ zbir kap k + kap k
    by_cases hik : i < k
    · have := ih hik; omega
    · have : i = k := by omega
      subst this; omega

/-- Ako kapaciteti nisu ograničeni, veliki kapacitet postoji i posle svake faze k₀. -/
theorem neograniceno_dalje (kap : Nat → Nat) (h : ∀ M, ∃ k, M < kap k) (M k₀ : Nat) :
    ∃ k, k₀ ≤ k ∧ M < kap k := by
  obtain ⟨k, hk⟩ := h (M + zbir kap k₀)
  refine ⟨k, ?_, by omega⟩
  apply Classical.byContradiction
  intro hlt
  have := kap_le_zbir kap k k₀ (by omega)
  omega

/-- Faza u trenutku t: ostani u istoj fazi dok ima mesta; kad se iscrpi,
    pređi u neku kasniju (izabranu, ne nužno prvu) fazu dovoljno velikog kapaciteta. -/
noncomputable def faza (kap : Nat → Nat) (h : ∀ M, ∃ k, M < kap k) : Nat → Nat
  | 0 => Classical.choose (neograniceno_dalje kap h 0 0)
  | t + 1 =>
    if t + 1 < kap (faza kap h t) then faza kap h t
    else Classical.choose (neograniceno_dalje kap h (t + 1) (faza kap h t))

theorem faza_succ (kap : Nat → Nat) (h : ∀ M, ∃ k, M < kap k) (t : Nat) :
    faza kap h (t + 1) = if t + 1 < kap (faza kap h t) then faza kap h t
      else Classical.choose (neograniceno_dalje kap h (t + 1) (faza kap h t)) := rfl

/-- Jedan korak: ako je stanje t u fazi, i stanje t+1 je u svojoj fazi, faza ne ide unazad,
    a kapacitet ne opada (zid čuva sve razlike). -/
theorem faza_korak (kap : Nat → Nat) (h : ∀ M, ∃ k, M < kap k) (t : Nat) :
    t + 1 < kap (faza kap h (t + 1)) ∧ faza kap h t ≤ faza kap h (t + 1) ∧
    kap (faza kap h t) ≤ kap (faza kap h (t + 1)) := by
  by_cases hc : t + 1 < kap (faza kap h t)
  · rw [faza_succ, ite_eq_left hc]
    exact ⟨hc, Nat.le_refl _, Nat.le_refl _⟩
  · rw [faza_succ, ite_eq_right hc]
    have hs := Classical.choose_spec (neograniceno_dalje kap h (t + 1) (faza kap h t))
    exact ⟨hs.2, hs.1, by omega⟩

theorem faza_spec (kap : Nat → Nat) (h : ∀ M, ∃ k, M < kap k) (t : Nat) :
    t < kap (faza kap h t) ∧ faza kap h t ≤ faza kap h (t + 1) ∧
    kap (faza kap h t) ≤ kap (faza kap h (t + 1)) := by
  refine ⟨?_, (faza_korak kap h t).2⟩
  cases t with
  | zero => exact (Classical.choose_spec (neograniceno_dalje kap h 0 0)).2
  | succ t => exact (faza_korak kap h t).1

/-- **B3.** Ako kapaciteti nisu ograničeni, postoji raspored faza takav da pravilo naslednika
    iz stanja 0 zauvek daje nova stanja, faze idu redom, a na svakom prelazu nova
    arhitektura nije manja (zid čuva sve razlike). -/
theorem rast_omogucava_redom (kap : Nat → Nat) (h : ∀ M, ∃ k, M < kap k) :
    ∃ fz : Nat → Nat,
      (∀ t, fz t ≤ fz (t + 1)) ∧
      (∀ t, kap (fz t) ≤ kap (fz (t + 1))) ∧
      (∀ t, iter (· + 1) t 0 < kap (fz t)) ∧
      (∀ i j, i < j → iter (· + 1) i 0 ≠ iter (· + 1) j 0) := by
  refine ⟨faza kap h, fun t => (faza_spec kap h t).2.1, fun t => (faza_spec kap h t).2.2, ?_, ?_⟩
  · intro t
    rw [iter_naslednik]
    have := (faza_spec kap h t).1
    omega
  · intro i j hij
    rw [iter_naslednik, iter_naslednik]
    omega

/-- **B1 ⇔ B3.** Pravilo naslednika može, kroz faze koje idu redom i sa zidovima koji
    čuvaju sve razlike, zauvek da daje nova stanja ako i samo ako kapaciteti nisu ograničeni. -/
theorem beskonacno_iff_rast_redom (kap : Nat → Nat) :
    (∃ fz : Nat → Nat,
      (∀ t, fz t ≤ fz (t + 1)) ∧
      (∀ t, kap (fz t) ≤ kap (fz (t + 1))) ∧
      (∀ t, iter (· + 1) t 0 < kap (fz t)) ∧
      (∀ i j, i < j → iter (· + 1) i 0 ≠ iter (· + 1) j 0)) ↔
    (∀ M, ∃ k, M < kap k) := by
  constructor
  · rintro ⟨fz, -, -, hK, hnovo⟩ M
    obtain ⟨t, ht⟩ := beskonacno_trazi_rast (fun t => iter (· + 1) t 0) fz kap hK hnovo M
    exact ⟨fz t, ht⟩
  · exact rast_omogucava_redom kap

end Princip
