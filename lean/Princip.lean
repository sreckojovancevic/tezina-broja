/-
  Princip ograničene primenljivosti pravila: matematičko jezgro.
  Težina broja, Dodatak A (Srećko Jovančević; formalizacija: Claude).

  Čist Lean 4, bez Mathlib-a. Proveriti sa:  lean Princip.lean

  Sistem ima n stanja: stanja su prirodni brojevi manji od n (skup K(S)).
  Pravilo je funkcija f koja iz stanja pravi sledeće stanje: x_{t+1} = f(x_t).
-/

namespace Princip

/-- Stanje posle t primena pravila f, počev od x. -/
def iter (f : Nat → Nat) : Nat → Nat → Nat
  | 0, x => x
  | t + 1, x => f (iter f t x)

theorem iter_add (f : Nat → Nat) (x a b : Nat) :
    iter f (a + b) x = iter f b (iter f a x) := by
  induction b with
  | zero => rfl
  | succ b ih =>
    show f (iter f (a + b) x) = f (iter f b (iter f a x))
    rw [ih]

/-- Princip pregrada: n + 1 vrednosti u n mesta, dve moraju biti iste. -/
theorem pregrade (n : Nat) (f : Nat → Nat) (hf : ∀ i, i ≤ n → f i < n) :
    ∃ i j, i < j ∧ j ≤ n ∧ f i = f j := by
  induction n generalizing f with
  | zero => exact absurd (hf 0 (Nat.le_refl 0)) (Nat.not_lt_zero _)
  | succ n ih =>
    by_cases h : ∃ i, i ≤ n ∧ f i = f (n + 1)
    · obtain ⟨i, hi, he⟩ := h
      exact ⟨i, n + 1, by omega, Nat.le_refl _, he⟩
    · -- vrednost f(n+1) niko drugi ne pogađa: izbacimo je i sabijemo vrednosti
      have hne : ∀ i, i ≤ n → f i ≠ f (n + 1) := fun i hi he => h ⟨i, hi, he⟩
      let g : Nat → Nat := fun i => if f i < f (n + 1) then f i else f i - 1
      have hg : ∀ i, i ≤ n → g i < n := by
        intro i hi
        have h1 := hf i (by omega)
        have h2 := hf (n + 1) (Nat.le_refl _)
        have h3 := hne i hi
        show (if f i < f (n + 1) then f i else f i - 1) < n
        split <;> omega
      obtain ⟨i, j, hij, hjn, he⟩ := ih g hg
      refine ⟨i, j, hij, by omega, ?_⟩
      have h3 := hne i (by omega)
      have h4 := hne j hjn
      have he' : (if f i < f (n + 1) then f i else f i - 1) =
                 (if f j < f (n + 1) then f j else f j - 1) := he
      split at he' <;> split at he' <;> omega

/-- U sistemu sa n stanja, među prvih n + 1 stanja nekog procesa dva su ista. -/
theorem ponavljanje (n : Nat) (f : Nat → Nat) (x : Nat)
    (hK : ∀ t, iter f t x < n) :
    ∃ i j, i < j ∧ j ≤ n ∧ iter f i x = iter f j x :=
  pregrade n (fun t => iter f t x) (fun t _ => hK t)

/-- Kad se stanje jednom ponovi, proces kruži: posle toga se ponavlja zauvek. -/
theorem kruzi (f : Nat → Nat) (x i j : Nat) (h : iter f i x = iter f j x) (k : Nat) :
    iter f (i + k) x = iter f (j + k) x := by
  rw [iter_add, iter_add, h]

/-- Glavna teorema: u sistemu sa n stanja nijedan proces ne može zauvek
    da proizvodi nova (međusobno različita) stanja. -/
theorem nema_beskonacno_novih (n : Nat) (s : Nat → Nat) (hK : ∀ t, s t < n) :
    ¬ (∀ i j, i < j → s i ≠ s j) := by
  intro hnovo
  obtain ⟨i, j, hij, _, he⟩ := pregrade n s (fun t _ => hK t)
  exact hnovo i j hij he

/-- Pravilo n + 1 ne može ostati u K(S) = {0, …, n-1}: najkasnije posle n koraka izlazi. -/
theorem naslednik_izlazi (n x : Nat) : ¬ (x + n < n) := by omega

/-- Primer prekoračenja: u 32-bitnom registru posle 2³² − 1 dolazi 0. -/
example : (4294967295 : UInt32) + 1 = 0 := by decide

end Princip
