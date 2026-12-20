/-
  Mali, potpuno mašinski proveren deo Kolaca: svi početni brojevi od 1 do 1000
  stižu do predaha (do 1). Nije dokaz hipoteze (računarski je proverena do 2^71,
  D. Barina 2025), nego provera u kojoj Lean sam proverava svaki broj, bez native_decide.
  Čist Lean 4, bez Mathlib-a.
-/
import Princip
import Kolac

namespace Princip

/-- Stiže li x do 1 u najviše `gorivo` koraka? -/
def stize (gorivo x : Nat) : Bool :=
  match gorivo with
  | 0 => x == 1
  | g + 1 => x == 1 || stize g (kolac x)

theorem iter_pomeri (f : Nat → Nat) (x t : Nat) : iter f (t + 1) x = iter f t (f x) := by
  have h := iter_add f x 1 t
  rw [Nat.add_comm] at h
  exact h

/-- Ako provera kaže „stiže“, onda zaista postoji t sa iter kolac t x = 1. -/
theorem stize_tacno (gorivo x : Nat) (h : stize gorivo x = true) : ∃ t, iter kolac t x = 1 := by
  induction gorivo generalizing x with
  | zero =>
    simp only [stize, beq_iff_eq] at h
    exact ⟨0, h⟩
  | succ g ih =>
    simp only [stize, Bool.or_eq_true, beq_iff_eq] at h
    rcases h with h1 | h2
    · exact ⟨0, h1⟩
    · obtain ⟨t, ht⟩ := ih (kolac x) h2
      exact ⟨t + 1, by rw [iter_pomeri]; exact ht⟩

/-- Proveri sve brojeve od 1 do n. -/
def sviStizu (gorivo : Nat) : Nat → Bool
  | 0 => true
  | n + 1 => stize gorivo (n + 1) && sviStizu gorivo n

theorem sviStizu_tacno (gorivo n : Nat) (h : sviStizu gorivo n = true) :
    ∀ x, 1 ≤ x → x ≤ n → ∃ t, iter kolac t x = 1 := by
  induction n with
  | zero => intro x h1 h2; omega
  | succ n ih =>
    simp only [sviStizu, Bool.and_eq_true] at h
    intro x h1 h2
    by_cases hx : x = n + 1
    · subst hx; exact stize_tacno gorivo (n + 1) h.1
    · exact ih h.2 x h1 (by omega)

set_option maxRecDepth 1000000 in
theorem provera_do_1000 : sviStizu 200 1000 = true := by decide

/-- **Svi početni brojevi od 1 do 1000 stižu do predaha.** -/
theorem kolac_do_1000 : ∀ x, 1 ≤ x → x ≤ 1000 → ∃ t, iter kolac t x = 1 :=
  sviStizu_tacno 200 1000 provera_do_1000

end Princip
