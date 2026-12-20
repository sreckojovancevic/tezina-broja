/-
  Ko čuva čuvare? Zakon.
  Granica kao INVARIJANTA pravila: ako svaki pojedinačni korak čuva granicu,
  ceo sistem zauvek ostaje u njoj, bez spoljnog čuvara.
  Lokalno pravilo daje globalnu granicu. Čist Lean 4, bez Mathlib-a.
-/
import Princip
import Ro

namespace Princip

/-- Pravilo čuva granicu K(S) = {0, …, n−1}: iz stanja u K vodi u stanje u K. -/
def CuvaGranicu (f : Nat → Nat) (n : Nat) : Prop := ∀ a, a < n → f a < n

/-- **Granica utkana u pravilo.** Ako početno stanje jeste u K, a svaki korak čuva K,
    sistem je u K u svakom trenutku. Niko spolja ne čuva zid. -/
theorem invarijanta (f : Nat → Nat) (n x : Nat) (hx : x < n) (hf : CuvaGranicu f n) :
    ∀ t, iter f t x < n := by
  intro t
  induction t with
  | zero => exact hx
  | succ t ih => exact hf _ ih

/-- Zato ceo Princip važi bez spoljne pretpostavke: dovoljno je da pravilo čuva granicu.
    Rep i petlja, sa μ + λ ≤ n, slede iz same arhitekture pravila. -/
theorem ro_iz_invarijante (f : Nat → Nat) (n x : Nat) (hx : x < n) (hf : CuvaGranicu f n) :
    ∃ μ lam, RoOblik f x μ lam ∧ μ + lam ≤ n :=
  ro_postoji n f x (invarijanta f n x hx hf)

/-- Kontraprimer: naslednik NE čuva granicu (iz n − 1 vodi u n), pa mu je potreban
    spoljni zid, i zato izlazi (`naslednik_izlazi`). -/
theorem naslednik_ne_cuva (n : Nat) (hn : 0 < n) : ¬ CuvaGranicu (· + 1) n := by
  intro h
  have := h (n - 1) (by omega)
  simp at this
  omega

end Princip
