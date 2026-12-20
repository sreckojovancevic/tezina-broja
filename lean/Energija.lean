/-
  Energija kao uslov primene pravila.
  Pravilo postoji i bez energije, ali bez energije nema primene (nema iz čega da razlikuje).
  Čist Lean 4, bez Mathlib-a. Oslanja se na Princip.lean.
-/
import Princip

namespace Princip

/-- Primena broj k je dozvoljena ako za nju još ima energije:
    E₀ jedinica na početku, svaka primena troši ε. -/
def dozvoljena (E₀ ε k : Nat) : Prop := (k + 1) * ε ≤ E₀

/-- E1: bez energije nema primene. Pravilo postoji, ali nema efekta. -/
theorem bez_energije_nema_primene (ε : Nat) (hε : 0 < ε) (k : Nat) :
    ¬ dozvoljena 0 ε k := by
  unfold dozvoljena
  intro h
  have : 0 < (k + 1) * ε := Nat.mul_pos (Nat.succ_pos k) hε
  omega

/-- E2: primena k je dozvoljena ako i samo ako k < E₀ / ε (ukupno ⌊E₀/ε⌋ primena). -/
theorem energetska_granica (E₀ ε : Nat) (hε : 0 < ε) (k : Nat) :
    dozvoljena E₀ ε k ↔ k < E₀ / ε := by
  unfold dozvoljena
  rw [Nat.lt_iff_add_one_le, Nat.le_div_iff_mul_le hε]

/-- E3: dve granice. m primena koje daju m međusobno različitih stanja u sistemu sa n stanja,
    a sve su energetski dozvoljene: tada m ≤ n i m ≤ E₀ / ε. -/
theorem dve_granice (n E₀ ε m : Nat) (hε : 0 < ε) (s : Nat → Nat)
    (hE : ∀ k, k < m → dozvoljena E₀ ε k)
    (hK : ∀ k, k < m → s k < n)
    (hnovo : ∀ i j, i < j → j < m → s i ≠ s j) :
    m ≤ n ∧ m ≤ E₀ / ε := by
  constructor
  · -- prostor stanja: inače bi među prvih n + 1 stanja dva bila ista
    apply Classical.byContradiction
    intro h
    obtain ⟨i, j, hij, hjn, he⟩ := pregrade n s (fun i hi => hK i (by omega))
    exact hnovo i j hij (by omega) he
  · -- energija: poslednja primena (m − 1) mora biti dozvoljena
    cases m with
    | zero => exact Nat.zero_le _
    | succ m =>
      have := (energetska_granica E₀ ε hε m).mp (hE m (by omega))
      omega

end Princip
