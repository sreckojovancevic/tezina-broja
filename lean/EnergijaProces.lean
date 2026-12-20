/-
  „Dok postoji energija“: proces koji stoji kad nema energije.
  Ideja (apstraktan tip energije, proces koji staje): DeepSeek.
  Ispravljen model i dokazi: Claude. Čist Lean 4, bez Mathlib-a.

  OGRADA: energija je ovde APSTRAKTNA premisa (bilo koji tip E i predikat `dostupna`),
  a ne izvedena iz fizike. Landauer i holografska granica su fizičke premise
  koje se u konkretnoj primeni ubacuju kao uslovi.
-/
import Princip
import Ro

namespace Princip

open Classical

variable {E : Type}

/-- Proces sa energijom: u trenutku t pravilo f se primenjuje ako je energija dostupna;
    ako nije, sistem STOJI (stanje se ne menja). Pravilo f postoji sve vreme. -/
noncomputable def proces (f : Nat → Nat) (Et : Nat → E) (dostupna : E → Prop) (x : Nat) :
    Nat → Nat
  | 0 => x
  | t + 1 => if dostupna (Et t) then f (proces f Et dostupna x t) else proces f Et dostupna x t

variable (f : Nat → Nat) (Et : Nat → E) (dostupna : E → Prop) (x : Nat)

/-- 1. Bez energije sistem stoji: pravilo postoji, ali nema efekta. -/
theorem bez_energije_stoji (t : Nat) (h : ¬ dostupna (Et t)) :
    proces f Et dostupna x (t + 1) = proces f Et dostupna x t := by
  show (if dostupna (Et t) then _ else _) = _
  rw [ite_eq_right h]

/-- 2. Ako energije nema od trenutka N nadalje, posle N se ništa više ne menja. -/
theorem posle_energije_nista (N : Nat) (h : ∀ t, N ≤ t → ¬ dostupna (Et t)) :
    ∀ t, N ≤ t → proces f Et dostupna x t = proces f Et dostupna x N := by
  intro t ht
  induction t with
  | zero =>
    have : N = 0 := by omega
    subst this; rfl
  | succ t ih =>
    by_cases hN : N ≤ t
    · rw [bez_energije_stoji f Et dostupna x t (h t hN), ih hN]
    · have : N = t + 1 := by omega
      subst this; rfl

/-- 3. Zato se svako stanje koje proces ikada dostigne javlja već među prvih N + 1 stanja:
    energija za N koraka daje najviše N + 1 različitih stanja, ma koliko K(S) bio velik. -/
theorem sva_stanja_do_N (N : Nat) (h : ∀ t, N ≤ t → ¬ dostupna (Et t)) (t : Nat) :
    ∃ t', t' ≤ N ∧ proces f Et dostupna x t = proces f Et dostupna x t' := by
  by_cases ht : N ≤ t
  · exact ⟨N, Nat.le_refl _, posle_energije_nista f Et dostupna x N h t ht⟩
  · exact ⟨t, by omega, rfl⟩

/-- Kad je energija uvek dostupna, proces je obična primena pravila. -/
theorem proces_eq_iter (h : ∀ t, dostupna (Et t)) (t : Nat) :
    proces f Et dostupna x t = iter f t x := by
  induction t with
  | zero => rfl
  | succ t ih =>
    show (if dostupna (Et t) then _ else _) = f (iter f t x)
    rw [ite_eq_left (h t), ih]

/-- 4. Ro teorema sa energijom: ni neograničena energija ne produžava petlju.
    U sistemu sa n stanja proces ulazi u krug najkasnije posle n koraka. -/
theorem ro_sa_energijom (n : Nat) (h : ∀ t, dostupna (Et t))
    (hK : ∀ t, proces f Et dostupna x t < n) :
    ∃ μ lam, RoOblik f x μ lam ∧ μ + lam ≤ n := by
  apply ro_postoji n f x
  intro t
  rw [← proces_eq_iter f Et dostupna x h t]
  exact hK t

/-- 5. Energija je potreban, ali ne i dovoljan uslov za beskonačnu novinu:
    u sistemu sa n stanja ni stalna energija ne daje beskonačno novih stanja. -/
theorem energija_nije_dovoljna (n : Nat) (hK : ∀ t, proces f Et dostupna x t < n) :
    ¬ (∀ i j, i < j → proces f Et dostupna x i ≠ proces f Et dostupna x j) :=
  nema_beskonacno_novih n (proces f Et dostupna x) hK

end Princip
