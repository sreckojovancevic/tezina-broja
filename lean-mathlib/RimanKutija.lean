/-
  Riman u kutiji: Rimanova hipoteza (prava, iz Mathlib-a) kroz okvir konačnosti.
  Srećkovo pitanje; formalizacija: Claude.

  RH govori o beskonačno mnogo nula. Kutija visine T pokriva samo nule sa |Im s| ≤ T.
  Ovde se dokazuje: RH je tačno isto što i „RH u svakoj konačnoj kutiji“, i
  RH je OBORIVA: ako ne važi, pada već u nekoj konačnoj kutiji.
  NE dokazuje se ništa o samim nulama. Platt i Trudgian (2021) su računarski proverili
  kutiju visine 3·10¹², ali taj rezultat nije u Lean-u.
-/
import Mathlib

namespace RimanKutija

/-- RH do visine T: svaka netrivijalna nula ζ sa |Im s| ≤ T leži na liniji Re s = 1/2.
    (Uslovi su isti kao u Mathlib-ovoj definiciji `RiemannHypothesis`.) -/
def RHdo (T : ℝ) : Prop :=
  ∀ (s : ℂ) (_ : riemannZeta s = 0) (_ : ¬∃ n : ℕ, s = -2 * (n + 1)) (_ : s ≠ 1),
    |s.im| ≤ T → s.re = 1 / 2

/-- RH je isto što i RH u svakoj kutiji. -/
theorem rh_iff_sve_kutije : RiemannHypothesis ↔ ∀ T : ℝ, RHdo T := by
  constructor
  · intro h T s hz hn h1 _
    exact h s hz hn h1
  · intro h s hz hn h1
    exact h |s.im| s hz hn h1 le_rfl

/-- …dovoljno je i u svakoj kutiji celobrojne visine N. -/
theorem rh_iff_sve_konacne_kutije : RiemannHypothesis ↔ ∀ N : ℕ, RHdo (N : ℝ) := by
  constructor
  · intro h N
    exact (rh_iff_sve_kutije.mp h) N
  · intro h s hz hn h1
    exact h ⌈|s.im|⌉₊ s hz hn h1 (Nat.le_ceil _)

/-- **RH je oboriva konačnom proverom:** ako ne važi, postoji konačna kutija
    (celobrojne visine N) u kojoj provera pada. -/
theorem rh_oboriva : ¬ RiemannHypothesis ↔ ∃ N : ℕ, ¬ RHdo (N : ℝ) := by
  rw [rh_iff_sve_konacne_kutije, not_forall]

/-- Kutije su monotone: ako RH važi do T, važi i do svake manje visine. -/
theorem kutija_monotona {T T' : ℝ} (h : RHdo T) (hT : T' ≤ T) : RHdo T' := by
  intro s hz hn h1 hs
  exact h s hz hn h1 (le_trans hs hT)

end RimanKutija
