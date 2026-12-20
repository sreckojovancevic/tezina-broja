/-
  Ro teorema: precizan oblik „kruži dok sistem postoji“.
  Svaki proces u sistemu sa n stanja ima jedinstven rep μ (nova stanja)
  i jedinstvenu petlju λ ≥ 1 (ponavljanje), i važi μ + λ ≤ n.
  Čist Lean 4, bez Mathlib-a. Oslanja se na Princip.lean.
-/
import Princip

namespace Princip

/-- (μ, λ) je ro-oblik procesa: prvih μ + λ stanja su različita,
    a od koraka μ proces se ponavlja sa periodom λ. -/
def RoOblik (f : Nat → Nat) (x μ lam : Nat) : Prop :=
  0 < lam ∧
  (∀ i j, i < j → j < μ + lam → iter f i x ≠ iter f j x) ∧
  (∀ t, μ ≤ t → iter f (t + lam) x = iter f t x)

/-- Pomoćno: za svako m, ili su prvih m + 1 stanja različita,
    ili je ro-oblik već pronađen sa μ + λ ≤ m. -/
theorem ro_korak (f : Nat → Nat) (x : Nat) (m : Nat) :
    (∀ i j, i < j → j ≤ m → iter f i x ≠ iter f j x) ∨
    (∃ μ lam, RoOblik f x μ lam ∧ μ + lam ≤ m) := by
  induction m with
  | zero => left; intro i j hij hj; omega
  | succ m ih =>
    rcases ih with hd | ⟨μ, lam, hro, hle⟩
    · by_cases hrep : ∃ i, i ≤ m ∧ iter f i x = iter f (m + 1) x
      · obtain ⟨i, hi, he⟩ := hrep
        right
        refine ⟨i, m + 1 - i, ⟨by omega, ?_, ?_⟩, by omega⟩
        · intro a b hab hb
          exact hd a b hab (by omega)
        · intro t ht
          have hpocetak : iter f (i + (m + 1 - i)) x = iter f i x := by
            have : i + (m + 1 - i) = m + 1 := by omega
            rw [this, he]
          -- od i nadalje proces kruži
          have hk := kruzi f x (i + (m + 1 - i)) i hpocetak (t - i)
          have e1 : i + (m + 1 - i) + (t - i) = t + (m + 1 - i) := by omega
          have e2 : i + (t - i) = t := by omega
          rw [e1, e2] at hk
          exact hk
      · left
        intro i j hij hj
        by_cases hjm : j ≤ m
        · exact hd i j hij hjm
        · have hj' : j = m + 1 := by omega
          subst hj'
          exact fun he => hrep ⟨i, by omega, he⟩
    · right; exact ⟨μ, lam, hro, by omega⟩

/-- Ro teorema, postojanje: u sistemu sa n stanja svaki proces ima ro-oblik sa μ + λ ≤ n. -/
theorem ro_postoji (n : Nat) (f : Nat → Nat) (x : Nat) (hK : ∀ t, iter f t x < n) :
    ∃ μ lam, RoOblik f x μ lam ∧ μ + lam ≤ n := by
  rcases ro_korak f x n with hd | h
  · obtain ⟨i, j, hij, hjn, he⟩ := ponavljanje n f x hK
    exact absurd he (hd i j hij hjn)
  · exact h

/-- Ro teorema, jedinstvenost: rep μ i petlja λ su jednoznačno određeni. -/
theorem ro_jedinstven (f : Nat → Nat) (x μ lam μ' lam' : Nat)
    (h : RoOblik f x μ lam) (h' : RoOblik f x μ' lam') : μ = μ' ∧ lam = lam' := by
  obtain ⟨hl, hd, hp⟩ := h
  obtain ⟨hl', hd', hp'⟩ := h'
  -- x(μ+λ) = x(μ), pa μ + λ ne može biti unutar razlikovanog dela drugog oblika
  have e1 : μ + lam = μ' + lam' := by
    have a := hp μ (Nat.le_refl _)
    have b := hp' μ' (Nat.le_refl _)
    by_cases c1 : μ + lam < μ' + lam'
    · exact absurd a.symm (hd' μ (μ + lam) (by omega) c1)
    · by_cases c2 : μ' + lam' < μ + lam
      · exact absurd b.symm (hd μ' (μ' + lam') (by omega) c2)
      · omega
  have a := hp μ (Nat.le_refl _)
  have b := hp' μ' (Nat.le_refl _)
  rw [e1] at a
  -- x(μ) = x(N) = x(μ'), a oba indeksa su ispod N
  have hmm : iter f μ x = iter f μ' x := by rw [← a, b]
  have hm : μ = μ' := by
    apply Classical.byContradiction
    intro hne
    rcases Nat.lt_or_gt_of_ne hne with c | c
    · exact hd μ μ' c (by omega) hmm
    · exact hd' μ' μ c (by omega) hmm.symm
  exact ⟨hm, by omega⟩

end Princip
