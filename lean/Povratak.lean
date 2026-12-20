/-
  Poenkareov povratak, diskretna verzija.
  Zatvoren sistem bez gubitaka: ako pravilo ne gubi razlike (injektivno je na skupu stanja),
  svako stanje se posle nekog vremena vraća tačno u sebe. Nema repa, samo petlja.
  Pumpa nije potrebna: sistem se održava time što ništa ne gubi.
  Čist Lean 4, bez Mathlib-a. Oslanja se na Princip.lean.
-/
import Princip

namespace Princip

/-- Pravilo ne gubi razlike na skupu stanja {0, …, n−1}: različita stanja daju različita. -/
def BezGubitka (f : Nat → Nat) (n : Nat) : Prop :=
  ∀ a b, a < n → b < n → f a = f b → a = b

/-- Skraćivanje: ako se stanja u trenucima i i i + d poklapaju, a pravilo ne gubi razlike,
    poklapaju se već u trenucima 0 i d. -/
theorem skrati (f : Nat → Nat) (n x d : Nat) (hK : ∀ t, iter f t x < n)
    (hb : BezGubitka f n) :
    ∀ i, iter f i x = iter f (i + d) x → x = iter f d x := by
  intro i
  induction i with
  | zero => intro h; rw [Nat.zero_add] at h; exact h
  | succ i ih =>
    intro h
    apply ih
    have e : i + 1 + d = (i + d) + 1 := by omega
    rw [e] at h
    exact hb _ _ (hK i) (hK (i + d)) h

/-- **Povratak.** U zatvorenom sistemu sa n stanja, u kome pravilo ne gubi razlike,
    svako početno stanje x se vraća u sebe posle k koraka, za neko 1 ≤ k ≤ n. -/
theorem povratak (f : Nat → Nat) (n x : Nat) (hK : ∀ t, iter f t x < n)
    (hb : BezGubitka f n) :
    ∃ k, 0 < k ∧ k ≤ n ∧ iter f k x = x := by
  obtain ⟨i, j, hij, hjn, he⟩ := ponavljanje n f x hK
  have e : j = i + (j - i) := by omega
  rw [e] at he
  have h0 := skrati f n x (j - i) hK hb i he
  exact ⟨j - i, by omega, by omega, h0.symm⟩

/-- …i vraća se zauvek: posle svakog umnoška k ponovo je u x. -/
theorem povratak_zauvek (f : Nat → Nat) (x k : Nat) (h : iter f k x = x) :
    ∀ m, iter f (m * k) x = x := by
  intro m
  induction m with
  | zero => simp [iter]
  | succ m ih =>
    have e : (m + 1) * k = m * k + k := by rw [Nat.succ_mul]
    rw [e, iter_add, ih, h]

/-- Kontraprimer: kad pravilo gubi razlike, povratka nema. Pravilo „sve u 1“ spaja
    stanja 0 i 1 (gubi razliku), pa se iz 0 nikad ne vraća u 0: postoji rep, a ne samo petlja. -/
theorem gubitak_bez_povratka :
    ¬ BezGubitka (fun _ => 1) 2 ∧ ¬ ∃ k, 0 < k ∧ iter (fun _ => 1) k 0 = 0 := by
  constructor
  · intro hb
    have := hb 0 1 (by omega) (by omega) rfl
    omega
  · rintro ⟨k, hk, h⟩
    cases k with
    | zero => omega
    | succ k => exact absurd h (by simp [iter])

end Princip
