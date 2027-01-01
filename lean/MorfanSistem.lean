/-
  Morfan sistem (1. jan 2027). Ideja Srećkova, Lean Claude.

  Lestvica emergencije (vreme-tumacenje, odeljak 12): sistem je „morfan“ ako
  u nacrtu ima DOZVOLU da menja sopstveno pravilo („ako ne možeš ovde,
  prilagodi te parametre i pokušaj ponovo“). Model:
    * stanje s < n, pravilo (indeks) r < m, R r s je primena pravila r na s;
    * dozvola D s r daje sledeće pravilo iz trenutnog stanja i pravila.
  Dozvola sama se ne menja: ona je nacrt, prostor dopuštene promene.
  Teoreme:
    * bez dozvole (D ne menja pravilo) pravilo ostaje isto zauvek;
    * i sa dozvolom, u konačnoj kutiji (n stanja, m pravila) par
      (stanje, pravilo) mora da se ponovi u najviše m·n koraka,
      a posle toga sistem kruži zauvek.
  Promena pravila, dakle, sama ne izlazi iz kutije: novo donosi tek rast
  kapaciteta (DinamickaArhitektura, SamoodrziviRast) ili izlazak iz kutije.
  Ovo je model, ne teorija svesti.
-/
import Princip

namespace Princip

/-- Jedan korak morfnog sistema na paru (stanje, pravilo). -/
def korakM (R D : Nat → Nat → Nat) (p : Nat × Nat) : Nat × Nat :=
  (R p.2 p.1, D p.1 p.2)

/-- Putanja morfnog sistema od početnog para p₀. -/
def putM (R D : Nat → Nat → Nat) (p₀ : Nat × Nat) : Nat → Nat × Nat
  | 0 => p₀
  | t + 1 => korakM R D (putM R D p₀ t)

/-- Bez dozvole promene pravilo ostaje ono sa kojim je sistem počeo. -/
theorem bez_dozvole (R D : Nat → Nat → Nat) (p₀ : Nat × Nat)
    (hD : ∀ s r, D s r = r) (t : Nat) : (putM R D p₀ t).2 = p₀.2 := by
  induction t with
  | zero => rfl
  | succ t ih => show D _ _ = p₀.2; rw [hD]; exact ih

/-- Kodiranje para u jedno stanje kutije veličine m·n. -/
theorem kod_jedinstven (n r₁ s₁ r₂ s₂ : Nat) (h₁ : s₁ < n) (h₂ : s₂ < n)
    (he : r₁ * n + s₁ = r₂ * n + s₂) : r₁ = r₂ ∧ s₁ = s₂ := by
  have hn : 0 < n := by omega
  have e1 : (r₁ * n + s₁) % n = s₁ := by
    rw [Nat.add_comm, Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt h₁]
  have e2 : (r₂ * n + s₂) % n = s₂ := by
    rw [Nat.add_comm, Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt h₂]
  have hs : s₁ = s₂ := by rw [← e1, ← e2, he]
  subst hs
  have : r₁ * n = r₂ * n := by omega
  exact ⟨Nat.eq_of_mul_eq_mul_right hn this, rfl⟩

theorem kod_granica (n m r s : Nat) (hs : s < n) (hr : r < m) :
    r * n + s < m * n := by
  have h : (r + 1) * n ≤ m * n := Nat.mul_le_mul_right n (by omega)
  rw [Nat.succ_mul] at h
  omega

/-- Morfan sistem u konačnoj kutiji ponavlja par (stanje, pravilo)
    u najviše m·n koraka. -/
theorem morfan_ponavlja (n m : Nat) (R D : Nat → Nat → Nat) (p₀ : Nat × Nat)
    (hK : ∀ t, (putM R D p₀ t).1 < n ∧ (putM R D p₀ t).2 < m) :
    ∃ i j, i < j ∧ j ≤ m * n ∧ putM R D p₀ i = putM R D p₀ j := by
  let e := fun t => (putM R D p₀ t).2 * n + (putM R D p₀ t).1
  obtain ⟨i, j, hij, hj, he⟩ :=
    pregrade (m * n) e (fun t _ => kod_granica n m _ _ (hK t).1 (hK t).2)
  obtain ⟨hr, hs⟩ := kod_jedinstven n _ _ _ _ (hK i).1 (hK j).1 he
  exact ⟨i, j, hij, hj, Prod.ext hs hr⟩

/-- Kad se par jednom ponovi, morfan sistem kruži zauvek. -/
theorem morfan_kruzi (R D : Nat → Nat → Nat) (p₀ : Nat × Nat) (i j : Nat)
    (h : putM R D p₀ i = putM R D p₀ j) (k : Nat) :
    putM R D p₀ (i + k) = putM R D p₀ (j + k) := by
  induction k with
  | zero => exact h
  | succ k ih =>
    show korakM R D (putM R D p₀ (i + k)) = korakM R D (putM R D p₀ (j + k))
    rw [ih]

/-- Zbirno: učenje (promena pravila po dozvoli) u konačnoj kutiji se vrti u krug. -/
theorem morfan_u_kutiji (n m : Nat) (R D : Nat → Nat → Nat) (p₀ : Nat × Nat)
    (hK : ∀ t, (putM R D p₀ t).1 < n ∧ (putM R D p₀ t).2 < m) :
    ∃ i j, i < j ∧ j ≤ m * n ∧
      ∀ k, putM R D p₀ (i + k) = putM R D p₀ (j + k) := by
  obtain ⟨i, j, hij, hj, h⟩ := morfan_ponavlja n m R D p₀ hK
  exact ⟨i, j, hij, hj, morfan_kruzi R D p₀ i j h⟩

end Princip

#print axioms Princip.morfan_u_kutiji
#print axioms Princip.bez_dozvole
