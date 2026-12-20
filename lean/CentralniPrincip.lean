/-
  Centralni princip: jedna teorema koja povezuje sve delove.
  Princip ograničene primenljivosti pravila (Srećko Jovančević), formalizacija: Claude.
  Čist Lean 4, bez Mathlib-a. Oslanja se na Princip.lean, Ro.lean, Arhitektura.lean.
-/
import Princip
import Ro
import Arhitektura
import Rast

namespace Princip

/-- B2 (slobodni model, slab oblik): ako kapaciteti nisu ograničeni, postoji niz stanja i NEKI
    raspored faza. Prelazi nisu modelovani, pa ovo NIJE deo centralnog principa;
    jaki oblik je `rast_omogucava_redom` (B3) u Rast.lean. -/
theorem rast_omogucava (kap : Nat → Nat) (h : ∀ M, ∃ k, M < kap k) :
    ∃ s faza : Nat → Nat, (∀ t, s t < kap (faza t)) ∧ (∀ i j, i < j → s i ≠ s j) := by
  refine ⟨fun t => t, fun t => Classical.choose (h t), ?_, ?_⟩
  · intro t
    exact Classical.choose_spec (h t)
  · intro i j hij
    show i ≠ j
    omega

/-- B1 ⇔ B2 u slobodnom modelu (slab oblik, samo radi poređenja). -/
theorem beskonacno_iff_rast (kap : Nat → Nat) :
    (∃ s faza : Nat → Nat, (∀ t, s t < kap (faza t)) ∧ (∀ i j, i < j → s i ≠ s j)) ↔
    (∀ M, ∃ k, M < kap k) := by
  constructor
  · rintro ⟨s, faza, hK, hnovo⟩ M
    obtain ⟨t, ht⟩ := beskonacno_trazi_rast s faza kap hK hnovo M
    exact ⟨faza t, ht⟩
  · exact rast_omogucava kap

/-- Drugi deo kao ekvivalencija: zid čuva sve razlike ako i samo ako nova arhitektura nije manja. -/
theorem zid_iff (n₁ n₂ : Nat) :
    (∃ φ : Nat → Nat, (∀ a, a < n₁ → φ a < n₂) ∧ (∀ a b, a < b → b < n₁ → φ a ≠ φ b)) ↔
    n₁ ≤ n₂ := by
  constructor
  · rintro ⟨φ, hφ, hcuva⟩
    exact zid_cuva_samo_ako_nije_manja n₁ n₂ φ hφ hcuva
  · exact zid_propusta_sve n₁ n₂

/-- **Centralni princip.**
    (1) U arhitekturi sa n stanja svako pravilo, primenjeno iz bilo kog početnog stanja,
        ima jedinstven rep μ i petlju λ ≥ 1 sa μ + λ ≤ n: posle najviše n koraka ne stvara
        ništa novo, samo kruži.
    (2) Prelaz u novu arhitekturu može sačuvati sve razlike ako i samo ako nova nije manja.
    (3) Pravilo naslednika može, kroz faze koje idu redom i sa zidovima koji čuvaju sve
        razlike, zauvek da daje nova stanja ako i samo ako kapaciteti arhitektura nisu
        ograničeni (B1 ⇔ B3). -/
theorem centralni_princip :
    (∀ (n : Nat) (f : Nat → Nat) (x : Nat), (∀ t, iter f t x < n) →
        ∃ μ lam, RoOblik f x μ lam ∧ μ + lam ≤ n ∧
          ∀ μ' lam', RoOblik f x μ' lam' → μ' = μ ∧ lam' = lam) ∧
    (∀ n₁ n₂ : Nat,
        (∃ φ : Nat → Nat, (∀ a, a < n₁ → φ a < n₂) ∧ (∀ a b, a < b → b < n₁ → φ a ≠ φ b)) ↔
        n₁ ≤ n₂) ∧
    (∀ kap : Nat → Nat,
        (∃ fz : Nat → Nat,
          (∀ t, fz t ≤ fz (t + 1)) ∧
          (∀ t, kap (fz t) ≤ kap (fz (t + 1))) ∧
          (∀ t, iter (· + 1) t 0 < kap (fz t)) ∧
          (∀ i j, i < j → iter (· + 1) i 0 ≠ iter (· + 1) j 0)) ↔
        (∀ M, ∃ k, M < kap k)) := by
  refine ⟨?_, zid_iff, beskonacno_iff_rast_redom⟩
  intro n f x hK
  obtain ⟨μ, lam, hro, hle⟩ := ro_postoji n f x hK
  refine ⟨μ, lam, hro, hle, ?_⟩
  intro μ' lam' hro'
  exact ro_jedinstven f x μ' lam' μ lam hro' hro

end Princip
