/-
  Princip ograničene primenljivosti pravila: opšti oblik (Mathlib).
  Isto što i Princip.lean / Arhitektura.lean, ali za BILO KOJI konačan skup stanja S,
  a ne samo za brojeve 0 … n−1. Stanja mogu biti bilo šta: registri, konfiguracije,
  čestice, reči, … dovoljno je da ih ima konačno mnogo.
-/
import Mathlib

namespace PrincipOpste

open Function

variable {S T : Type*}

/-! ## Deo 1: konačnost prostora stanja -/

/-- Glavna teorema, opšti oblik: u konačnom skupu stanja nijedan beskonačan niz
    ne može da daje samo nova (međusobno različita) stanja. -/
theorem nema_beskonacno_novih [Finite S] (s : ℕ → S) : ¬ Injective s :=
  not_injective_infinite_finite s

/-- Svaki proces x, f x, f (f x), … u konačnom skupu stanja ponovi neko stanje. -/
theorem ponavljanje [Finite S] (f : S → S) (x : S) :
    ∃ i j, i < j ∧ f^[i] x = f^[j] x := by
  obtain ⟨i, j, hne, he⟩ := Finite.exists_ne_map_eq_of_infinite (fun t : ℕ => f^[t] x)
  rcases lt_or_gt_of_ne hne with h | h
  · exact ⟨i, j, h, he⟩
  · exact ⟨j, i, h, he.symm⟩

/-- …i to najkasnije posle |S| koraka. -/
theorem ponavljanje_ograniceno [Fintype S] (f : S → S) (x : S) :
    ∃ i j, i < j ∧ j ≤ Fintype.card S ∧ f^[i] x = f^[j] x := by
  obtain ⟨a, b, hne, he⟩ := Fintype.exists_ne_map_eq_of_card_lt
    (fun t : Fin (Fintype.card S + 1) => f^[(t : ℕ)] x) (by simp)
  rcases lt_or_gt_of_ne hne with h | h
  · exact ⟨a, b, h, Nat.lt_succ_iff.mp b.2, he⟩
  · exact ⟨b, a, h, Nat.lt_succ_iff.mp a.2, he.symm⟩

/-- Kad se stanje jednom ponovi, proces kruži. -/
theorem kruzi (f : S → S) (x : S) {i j : ℕ} (h : f^[i] x = f^[j] x) (k : ℕ) :
    f^[k + i] x = f^[k + j] x := by
  rw [iterate_add_apply, iterate_add_apply, h]

/-! ## Deo 2: promena arhitekture (zid) -/

/-- Zid: prelaz φ iz većeg u manji konačan skup stanja spaja dva različita stanja u jedno. -/
theorem zid_gubi_razliku [Fintype S] [Fintype T] (φ : S → T)
    (h : Fintype.card T < Fintype.card S) : ∃ a b, a ≠ b ∧ φ a = φ b :=
  Fintype.exists_ne_map_eq_of_card_lt φ h

/-- Prelaz koji čuva sve razlike moguć je samo ako nova arhitektura nije manja. -/
theorem zid_cuva_samo_ako_nije_manja [Fintype S] [Fintype T] (φ : S → T)
    (hφ : Injective φ) : Fintype.card S ≤ Fintype.card T :=
  Fintype.card_le_of_injective φ hφ

/-- Zid kao ekvivalencija: prelaz koji čuva sve razlike postoji
    ako i samo ako nova arhitektura nije manja. -/
theorem zid_iff [Fintype S] [Fintype T] :
    (∃ φ : S → T, Injective φ) ↔ Fintype.card S ≤ Fintype.card T := by
  constructor
  · rintro ⟨φ, hφ⟩
    exact Fintype.card_le_of_injective φ hφ
  · intro h
    obtain ⟨e⟩ := Function.Embedding.nonempty_of_card_le h
    exact ⟨e, e.injective⟩

end PrincipOpste
