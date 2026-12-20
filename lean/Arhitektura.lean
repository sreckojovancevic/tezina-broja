/-
  Promena arhitekture: prelaz kroz zid i rast kapaciteta.
  Čist Lean 4, bez Mathlib-a. Oslanja se na Princip.lean.
-/
import Princip

namespace Princip

/-- Teorema A (zid): prelaz φ iz n₁ stanja u n₂ < n₁ stanja ne može sačuvati sve razlike:
    dva različita stara stanja postaju isto novo stanje. -/
theorem zid_gubi_razliku (n₁ n₂ : Nat) (φ : Nat → Nat)
    (hφ : ∀ a, a < n₁ → φ a < n₂) (hmanje : n₂ < n₁) :
    ∃ a b, a < b ∧ b < n₁ ∧ φ a = φ b := by
  obtain ⟨a, b, hab, hb, he⟩ := pregrade n₂ φ (fun i hi => hφ i (by omega))
  exact ⟨a, b, hab, by omega, he⟩

/-- Teorema A, obrnuti smer: ako prelaz čuva sve razlike, nova arhitektura nije manja. -/
theorem zid_cuva_samo_ako_nije_manja (n₁ n₂ : Nat) (φ : Nat → Nat)
    (hφ : ∀ a, a < n₁ → φ a < n₂)
    (hcuva : ∀ a b, a < b → b < n₁ → φ a ≠ φ b) : n₁ ≤ n₂ := by
  apply Classical.byContradiction
  intro h
  obtain ⟨a, b, hab, hb, he⟩ := zid_gubi_razliku n₁ n₂ φ hφ (by omega)
  exact hcuva a b hab hb he

/-- …a ako nova arhitektura nije manja, postoji prelaz koji čuva sve razlike (identitet). -/
theorem zid_propusta_sve (n₁ n₂ : Nat) (h : n₁ ≤ n₂) :
    ∃ φ : Nat → Nat, (∀ a, a < n₁ → φ a < n₂) ∧ (∀ a b, a < b → b < n₁ → φ a ≠ φ b) :=
  ⟨id, fun a ha => by simp; omega, fun a b hab _ => by simp; omega⟩

/-- Teorema B (rast): ako proces kroz faze stalno daje nova stanja, kapaciteti faza
    nisu ograničeni. faza t je faza u trenutku t, kap k je kapacitet faze k. -/
theorem beskonacno_trazi_rast (s faza kap : Nat → Nat)
    (hK : ∀ t, s t < kap (faza t))
    (hnovo : ∀ i j, i < j → s i ≠ s j) :
    ∀ M, ∃ t, M < kap (faza t) := by
  intro M
  apply Classical.byContradiction
  intro h
  have hgr : ∀ t, s t < M + 1 := fun t => by
    have h1 := hK t
    have h2 : ¬ M < kap (faza t) := fun hlt => h ⟨t, hlt⟩
    omega
  exact nema_beskonacno_novih (M + 1) s hgr hnovo

/-- Teorema B, ekvivalentni oblik: ako su sve arhitekture ograničene istim N,
    ni beskonačan niz faza ne daje beskonačno mnogo novih razlika. -/
theorem ograniceni_kapaciteti (s faza kap : Nat → Nat) (N : Nat)
    (hK : ∀ t, s t < kap (faza t)) (hN : ∀ k, kap k ≤ N) :
    ¬ (∀ i j, i < j → s i ≠ s j) := by
  intro hnovo
  obtain ⟨t, ht⟩ := beskonacno_trazi_rast s faza kap hK hnovo N
  have := hN (faza t)
  omega

end Princip
