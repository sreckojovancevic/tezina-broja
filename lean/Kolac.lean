/-
  Kolacova hipoteza u konačnoj kutiji.
  U kutiji sa najviše N stanja Kolacova putanja može da završi samo na tri načina:
  udari u zid (pređe kapacitet), stigne do predaha (1 → 4 → 2 → 1),
  ili uđe u drugu petlju koja ne sadrži 1. Četvrtog ishoda nema.
  Princip NE rešava hipotezu; deli je na njena dva otvorena dela:
  „nema druge petlje“ i „nijedna putanja ne beži“.
  Čist Lean 4, bez Mathlib-a. Oslanja se na Princip.lean.
-/
import Princip

namespace Princip

/-- Kolacovo pravilo: paran → n/2, neparan → 3n + 1. -/
def kolac (n : Nat) : Nat := if n % 2 = 0 then n / 2 else 3 * n + 1

/-- Predah: 1 → 4 → 2 → 1. -/
example : iter kolac 3 1 = 1 := by decide

-- Primer: 27 stiže do 1 posle 111 koraka.
set_option maxRecDepth 100000 in
example : iter kolac 111 27 = 1 := by decide

/-- **Kolac u kutiji.** Za svaku granicu N i svaki početni broj x:
    ili putanja udari u zid (dostigne N), ili zauvek ostaje u kutiji, i tada ili stigne do 1,
    ili od nekog trenutka i kruži u petlji koja nikad ne prolazi kroz 1. -/
theorem kolac_u_kutiji (N x : Nat) :
    (∃ t, N ≤ iter kolac t x) ∨
    ((∀ t, iter kolac t x < N) ∧
      ((∃ t, iter kolac t x = 1) ∨
       (∃ i j, i < j ∧ j ≤ N ∧
          (∀ k, iter kolac (i + k) x = iter kolac (j + k) x) ∧
          (∀ t, iter kolac t x ≠ 1)))) := by
  by_cases hzid : ∃ t, N ≤ iter kolac t x
  · exact Or.inl hzid
  · right
    have hK : ∀ t, iter kolac t x < N := fun t =>
      Nat.lt_of_not_le (fun hle => hzid ⟨t, hle⟩)
    refine ⟨hK, ?_⟩
    by_cases h1 : ∃ t, iter kolac t x = 1
    · exact Or.inl h1
    · right
      obtain ⟨i, j, hij, hjN, he⟩ := ponavljanje N kolac x hK
      exact ⟨i, j, hij, hjN, kruzi kolac x i j he, fun t ht => h1 ⟨t, ht⟩⟩

/-- Predah i druga petlja se isključuju: ko stigne do 1, nije u petlji bez 1. -/
theorem predah_iskljucuje_drugu_petlju (x : Nat) (h1 : ∃ t, iter kolac t x = 1) :
    ¬ (∀ t, iter kolac t x ≠ 1) := by
  intro h
  obtain ⟨t, ht⟩ := h1
  exact h t ht

end Princip
