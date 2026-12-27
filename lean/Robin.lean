/-
  Robinov kriterijum u kutiji (Robin 1984): Rimanova hipoteza važi ⇔ za svako n > 5040
      σ(n) < e^γ · n · ln ln n,
  gde je σ(n) zbir delilaca broja n, a e^γ = 1,7810724… (γ je Ojlerova konstanta).
  Pitanje Srećkovo (video sa Facebook-a: „5040 je poslednji“), kod Claude. Čist Lean 4, bez Mathlib-a.

  Deo 1. Pokaz: kao Goldbah, kriterijum je tipa „za svako n“, pa je u kutiji OBORIV
         (jedan broj iznad linije posle 5040 bi srušio RH), a nijedna konačna provera ga ne potvrđuje.
  Deo 2. Lean sam računa σ(n) i proverava celobrojne sertifikate:
         26 brojeva od 3 do 5040 PRELAZE liniju, a 5041, 7560, 10080, 15120, 27720 i 55440 NE prelaze.

  Lean ovde nema realne brojeve ni ln. Zato je most do ln napisan u celim brojevima i
  počiva samo na ovim spoljnim činjenicama (proverljive na bilo kom kalkulatoru):
      2,718281 < e < 2,718282        1,781072 < e^γ < 1,781073
  i na tome da je eksponencijalna funkcija rastuća:
      n^b · M^a ≤ eL^a        ⇒  ln n ≤ a/b        (jer n^b ≤ (eL/M)^a < e^a)
      a^d · M^c ≤ eL^c · b^d  ⇒  ln ln n ≤ c/d
      σ · M · d ≥ gH · n · c   ⇒  σ > e^γ · n · ln ln n            (PRELAZI)
  i obrnuto sa eH i gL za NE PRELAZI. Sertifikate (a, c) pravi robin_sertifikati.py.
  Stepeni se računaju kvadriranjem (`pw`), a `pw_tacno` dokazuje da je to isto što i x^k.
  Što Lean dokazuje: tačne vrednosti σ(n) i sve celobrojne nejednakosti. Što ne dokazuje:
  gornje dve granice za e i e^γ, niti samu Robinovu teoremu (RH ⇔ kriterijum).
-/
import LogikaKutije

namespace Princip

/-! ## Deo 1: pokaz u kutiji -/

/-- Robinov kriterijum za datu nejednakost `R n` („σ(n) < e^γ·n·ln ln n“), apstraktno. -/
def Robin (R : Nat → Prop) : Prop := ∀ n, 5040 < n → R n

/-- **Oboriv:** kriterijum pada ⇔ postoji konačna kutija u kojoj provera pada. -/
theorem robin_oboriv (R : Nat → Prop) :
    ¬ Robin R ↔ ∃ N, ¬ (∀ n, n < N → 5040 < n → R n) :=
  za_svako_oboriva (fun n => 5040 < n → R n)

/-! ## Deo 2: σ(n) i celobrojni sertifikati -/

/-- Zbir delilaca broja n koji nisu veći od d (prosto, red po red). -/
def zbirDo (n : Nat) : Nat → Nat
  | 0 => 0
  | d + 1 => (if n % (d + 1) = 0 then d + 1 else 0) + zbirDo n d

/-- σ(n): zbir svih delilaca broja n. -/
def sigma (n : Nat) : Nat := zbirDo n n

/-- Stepenovanje kvadriranjem (gorivo g: dovoljno je k < 2^g). -/
def pw : (g x k : Nat) → Nat
  | 0, _, _ => 1
  | g + 1, x, k => if k = 0 then 1 else
      if k % 2 = 0 then pw g (x * x) (k / 2) else x * pw g (x * x) (k / 2)

theorem pw_tacno (g x k : Nat) (h : k < 2 ^ g) : pw g x k = x ^ k := by
  induction g generalizing x k with
  | zero => simp at h; subst h; simp [pw]
  | succ g ih =>
    have hk : k / 2 < 2 ^ g := by rw [Nat.pow_succ] at h; omega
    have e : x ^ k = (x * x) ^ (k / 2) * x ^ (k % 2) := by
      rw [← Nat.pow_two, ← Nat.pow_mul, ← Nat.pow_add, Nat.mul_comm 2]
      congr 1; omega
    unfold pw
    by_cases h0 : k = 0
    · simp [h0]
    · simp only [h0, ↓reduceIte, ih (x * x) (k / 2) hk]
      by_cases h2 : k % 2 = 0
      · simp [h2, e]
      · have : k % 2 = 1 := by omega
        simp [e, this, Nat.mul_comm]

/-- Gorivo za pw: svi izložioci ovde su manji od 2^20. -/
def G : Nat := 20

def B : Nat := 10000          -- imenilac za ln n
def D : Nat := 10000          -- imenilac za ln ln n
def M : Nat := 1000000        -- razmera za konstante
def eL : Nat := 2718281       -- e  > eL / M
def eH : Nat := 2718282       -- e  < eH / M
def gL : Nat := 1781072       -- e^γ > gL / M
def gH : Nat := 1781073       -- e^γ < gH / M

/-- Sertifikat da n PRELAZI liniju: ln n ≤ a/B, ln ln n ≤ c/D, σ ≥ (gH/M)·n·(c/D). -/
def prelazi (n s a c : Nat) : Bool :=
  pw G n B * pw G M a ≤ pw G eL a && pw G a D * pw G M c ≤ pw G eL c * pw G B D && gH * n * c ≤ s * M * D

/-- Sertifikat da n NE prelazi liniju: ln n ≥ a/B, ln ln n ≥ c/D, σ < (gL/M)·n·(c/D). -/
def nePrelazi (n s a c : Nat) : Bool :=
  pw G eH a ≤ pw G n B * pw G M a && pw G eH c * pw G B D ≤ pw G a D * pw G M c && s * M * D < gL * n * c

/-- (n, σ(n), a, c) -/
def listaPrelazi : List (Nat × Nat × Nat × Nat) := [
  (3, 4, 10988, 944),
  (4, 7, 13864, 3269),
  (5, 6, 16096, 4761),
  (6, 12, 17919, 5834),
  (8, 15, 20796, 7323),
  (9, 13, 21974, 7874),
  (10, 18, 23027, 8342),
  (12, 28, 24851, 9105),
  (16, 31, 27727, 10200),
  (18, 39, 28905, 10616),
  (20, 42, 29959, 10974),
  (24, 60, 31782, 11565),
  (30, 72, 34013, 12243),
  (36, 91, 35837, 12765),
  (48, 124, 38714, 13538),
  (60, 168, 40945, 14098),
  (72, 195, 42768, 14534),
  (84, 224, 44310, 14888),
  (120, 360, 47876, 15662),
  (180, 546, 51931, 16475),
  (240, 744, 54808, 17014),
  (360, 1170, 58863, 17728),
  (720, 2418, 65794, 18841),
  (840, 2880, 67336, 19073),
  (2520, 9360, 78322, 20584),
  (5040, 19344, 85253, 21432)]

def listaNePrelazi : List (Nat × Nat × Nat × Nat) := [
  (5041, 5113, 85252, 21429),
  (7560, 28800, 89305, 21893),
  (10080, 39312, 92182, 22210),
  (15120, 59520, 96236, 22641),
  (27720, 112320, 102298, 23252),
  (55440, 232128, 109229, 23907)]

-- Lean sam računa σ(n) za svaki broj sa liste.
set_option maxRecDepth 1000000 in
theorem sigma_tacno :
    (listaPrelazi ++ listaNePrelazi).all (fun (n, s, _, _) => sigma n == s) = true := by decide

-- **26 brojeva od 3 do 5040 prelaze liniju.**
set_option maxRecDepth 1000000 in
theorem prelaze_26 : listaPrelazi.all (fun (n, s, a, c) => prelazi n s a c) = true := by decide

-- **5041, 7560, 10080 (najbliži iz videa), 15120, 27720 i 55440 ne prelaze.**
set_option maxRecDepth 1000000 in
theorem ne_prelaze : listaNePrelazi.all (fun (n, s, a, c) => nePrelazi n s a c) = true := by decide

/-- Svi izložioci su manji od 2^G, pa je `pw G x k = x ^ k` (teorema `pw_tacno`). -/
theorem izlozioci_mali :
    ((listaPrelazi ++ listaNePrelazi).all (fun (_, _, a, c) => a < 2 ^ G && c < 2 ^ G)
      && B < 2 ^ G && D < 2 ^ G) = true := by decide

example : listaPrelazi.length = 26 := by decide
example : sigma 12 = 28 := by decide           -- 1+2+3+4+6+12, kao u videu
set_option maxRecDepth 100000 in
example : sigma 5040 = 19344 := by decide

end Princip
