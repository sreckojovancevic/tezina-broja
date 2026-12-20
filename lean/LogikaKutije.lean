/-
  Logika kutije: šta konačna provera može, a šta ne može.
  Čist Lean 4, bez Mathlib-a.
-/
namespace Princip

/-- „Za svako n“ tvrdnja (tip Riman) je OBORIVA konačnom proverom:
    ako ne važi, postoji konačna granica N do koje provera pada. -/
theorem za_svako_oboriva (P : Nat → Prop) :
    (¬ ∀ n, P n) ↔ ∃ N, ¬ (∀ n, n < N → P n) := by
  constructor
  · intro h
    apply Classical.byContradiction
    intro h2
    apply h
    intro n
    apply Classical.byContradiction
    intro hn
    exact h2 ⟨n + 1, fun hall => hn (hall n (Nat.lt_succ_self n))⟩
  · rintro ⟨N, hN⟩ hall
    exact hN (fun n _ => hall n)

/-- …ali nije DOKAZIVA konačnom proverom: za svaku granicu N postoji tvrdnja
    koja važi za sve n < N, a ipak ne važi za svako n. -/
theorem za_svako_nedokaziva_konacno (N : Nat) :
    ∃ P : Nat → Prop, (∀ n, n < N → P n) ∧ ¬ ∀ n, P n :=
  ⟨fun n => n < N, fun _ h => h, fun h => Nat.lt_irrefl N (h N)⟩

/-- „Za svako x postoji t“ tvrdnja (tip Kolac) nije ni OBORIVA konačnom pretragom:
    to što t nije nađeno do granice N ne znači da tvrdnja ne važi. -/
theorem za_svako_postoji_neoboriva (N : Nat) :
    ∃ R : Nat → Nat → Prop, (∀ x, ∃ t, R x t) ∧ (∀ x, ∀ t, t < N → ¬ R x t) :=
  ⟨fun _ t => t = N, fun _ => ⟨N, rfl⟩, fun _ t ht h => by omega⟩

end Princip
