/-
  Goldbah u kutiji: svaki paran broj veći od 2 je zbir dva prosta broja (Goldbah, 1742).
  Pitanje Srećkovo („ne dokaz, nego pokaz“); kod Claude. Čist Lean 4, bez Mathlib-a.

  Deo 1. Pokaz: hipoteza je tipa „za svako n“, pa je u kutiji OBORIVA (jedan paran broj
         bez para bi je srušio), ali nijedna konačna provera je ne POTVRĐUJE.
  Deo 2. Mali, potpuno mašinski proveren deo: svi parni brojevi od 4 do 1000.
         Nije dokaz hipoteze (računarski je proverena do 4·10^18, Oliveira e Silva 2013).
-/
import LogikaKutije

namespace Princip

/-- Prost broj, bez Mathlib-a: bar 2 i nema delioca između 2 i n − 1. -/
def Prost (n : Nat) : Prop := 2 ≤ n ∧ ∀ d, 2 ≤ d → d < n → n % d ≠ 0

/-- Goldbahova hipoteza. -/
def Goldbah : Prop :=
  ∀ n, 4 ≤ n → n % 2 = 0 → ∃ p q, Prost p ∧ Prost q ∧ p + q = n

/-- Goldbah u kutiji veličine N: važi za sve parne brojeve manje od N. -/
def GoldbahDo (N : Nat) : Prop :=
  ∀ n, n < N → 4 ≤ n → n % 2 = 0 → ∃ p q, Prost p ∧ Prost q ∧ p + q = n

/-! ## Deo 1: pokaz u kutiji -/

/-- Goldbah važi ⇔ važi u svakoj konačnoj kutiji. -/
theorem goldbah_iff_sve_kutije : Goldbah ↔ ∀ N, GoldbahDo N := by
  constructor
  · intro h N n _ h4 h2
    exact h n h4 h2
  · intro h n h4 h2
    exact h (n + 1) n (Nat.lt_succ_self n) h4 h2

/-- **Oboriv:** Goldbah ne važi ⇔ postoji konačna kutija u kojoj provera pada. -/
theorem goldbah_oboriv : ¬ Goldbah ↔ ∃ N, ¬ GoldbahDo N := by
  have h := za_svako_oboriva (fun n => 4 ≤ n → n % 2 = 0 → ∃ p q, Prost p ∧ Prost q ∧ p + q = n)
  exact h

/-- Kutija je monotona: ko važi do N, važi i do svake manje granice. -/
theorem kutija_monotona (M N : Nat) (hMN : M ≤ N) (h : GoldbahDo N) : GoldbahDo M :=
  fun n hn => h n (Nat.lt_of_lt_of_le hn hMN)

/-! ## Deo 2: provera od 4 do 1000 -/

/-- Traži delioca od d naviše, dok je d·d ≤ n. Bez goriva odgovara „ne znam“ (false). -/
def bezDelioca (n : Nat) : (d gorivo : Nat) → Bool
  | _, 0 => false
  | d, g + 1 => if n < d * d then true else (n % d != 0 && bezDelioca n (d + 1) g)

theorem bezDelioca_tacno (n d g : Nat) (h : bezDelioca n d g = true) :
    ∀ e, d ≤ e → e * e ≤ n → n % e ≠ 0 := by
  induction g generalizing d with
  | zero => simp [bezDelioca] at h
  | succ g ih =>
    intro e hde hee
    unfold bezDelioca at h
    by_cases hlt : n < d * d
    · have : d * d ≤ e * e := Nat.mul_le_mul hde hde
      omega
    · simp only [hlt, ↓reduceIte] at h
      simp only [Bool.and_eq_true, bne_iff_ne, ne_eq] at h
      rcases Nat.eq_or_lt_of_le hde with hd | hd
      · subst hd; exact h.1
      · exact ih (d + 1) h.2 e hd hee

/-- Brza provera prostosti (deljenje do √n). -/
def jeProst (n : Nat) : Bool := decide (2 ≤ n) && bezDelioca n 2 n

theorem jeProst_tacno (n : Nat) (h : jeProst n = true) : Prost n := by
  simp only [jeProst, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨h2, hb⟩ := h
  have hsq := bezDelioca_tacno n 2 n hb
  refine ⟨h2, fun d hd hdn hmod => ?_⟩
  -- d deli n: n = d * e
  have hdvd : d ∣ n := Nat.dvd_of_mod_eq_zero hmod
  obtain ⟨e, he⟩ := hdvd
  have he2 : 2 ≤ e := by
    rcases Nat.lt_or_ge e 2 with h | h
    · have : e = 0 ∨ e = 1 := by omega
      rcases this with h0 | h1
      · subst h0; omega
      · subst h1; omega
    · exact h
  by_cases hdd : d * d ≤ n
  · exact hsq d hd hdd hmod
  · -- tada je e < d, pa je e · e ≤ d · e = n, a e deli n
    have hed : e < d := by
      rcases Nat.lt_or_ge e d with h | h
      · exact h
      · have : d * d ≤ d * e := Nat.mul_le_mul_left d h
        omega
    have hee : e * e ≤ n := by
      have : e * e ≤ d * e := Nat.mul_le_mul_right e (Nat.le_of_lt hed)
      omega
    have hme : n % e = 0 := by
      rw [he]; exact Nat.mul_mod_left d e
    exact hsq e he2 hee hme

/-- Traži prost p (od p naviše) takav da je i n − p prost. -/
def imaPar (n : Nat) : (p gorivo : Nat) → Bool
  | _, 0 => false
  | p, g + 1 => (decide (p ≤ n) && jeProst p && jeProst (n - p)) || imaPar n (p + 1) g

theorem imaPar_tacno (n p g : Nat) (h : imaPar n p g = true) :
    ∃ a b, Prost a ∧ Prost b ∧ a + b = n := by
  induction g generalizing p with
  | zero => simp [imaPar] at h
  | succ g ih =>
    simp only [imaPar, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at h
    rcases h with ⟨⟨hpn, hp⟩, hq⟩ | h
    · exact ⟨p, n - p, jeProst_tacno p hp, jeProst_tacno (n - p) hq, by omega⟩
    · exact ih (p + 1) h

/-- Proveri sve parne brojeve od 4 do n. -/
def sviParni : Nat → Bool
  | 0 => true
  | n + 1 => (decide (n + 1 < 4) || (n + 1) % 2 != 0 || imaPar (n + 1) 2 (n + 1)) && sviParni n

theorem sviParni_tacno (n : Nat) (h : sviParni n = true) : GoldbahDo (n + 1) := by
  induction n with
  | zero => intro m hm h4; omega
  | succ n ih =>
    simp only [sviParni, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq, bne_iff_ne,
      ne_eq] at h
    obtain ⟨hn, hrest⟩ := h
    intro m hm h4 h2
    rcases Nat.lt_or_ge m (n + 1) with hlt | hge
    · exact ih hrest m hlt h4 h2
    · have hm' : m = n + 1 := by omega
      subst hm'
      rcases hn with (h1 | h1) | h1
      · omega
      · exact absurd h2 h1
      · exact imaPar_tacno _ 2 _ h1

-- Lean sam proverava svaki paran broj od 4 do 1000 (decide, bez native_decide).
set_option maxRecDepth 1000000 in
theorem provera_do_1000 : sviParni 1000 = true := by decide

/-- **Goldbah važi u kutiji do 1000.** -/
theorem goldbah_do_1000 : GoldbahDo 1001 := sviParni_tacno 1000 provera_do_1000

/-! Kontrole -/
example : jeProst 997 = true := by decide
example : jeProst 1001 = false := by decide   -- 1001 = 7 · 11 · 13

end Princip
