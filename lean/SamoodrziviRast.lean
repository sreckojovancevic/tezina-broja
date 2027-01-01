/-
  Samoodrživi rast (1. jan 2027). Ideja Srećkova, Lean Claude.

  U `DinamickaArhitektura.lean` rast je zadat spolja (kapaciteti strogo rastu).
  Ovde sistem SAM odlučuje: faza se proširi za jedno stanje samo ako je održiva,
  inače ostaje ista. Granica je deo nacrta (kao autopoeza kod Maturane i Varele:
  sistem sam proizvodi svoju granicu), a „održivost“ je proizvoljan uslov.
    * ako je održivost ispunjena beskonačno mnogo puta, kapacitet je neograničen;
    * ako od nekog trenutka nikad nije, sistem se stabilizuje u konačnoj kutiji,
      u kojoj zarobljen proces mora da ponovi stanje (pa kruži);
    * i obrnuto: kapacitet je neograničen ako i samo ako je održivost česta.
  Isti nacrt daje ili rast bez kraja ili stabilnu kutiju; odluka je unutar sistema.
  „Održivost“ ovde nije biologija, nego bilo koji unutrašnji uslov sistema.
-/
import Princip

namespace Princip

/-- Kapacitet samoodrživog sistema: počinje sa k₀, a posle faze k raste za 1
    samo ako je faza k održiva. -/
def kapS (k₀ : Nat) (odrziv : Nat → Bool) : Nat → Nat
  | 0 => k₀
  | k + 1 => if odrziv k then kapS k₀ odrziv k + 1 else kapS k₀ odrziv k

/-- Jedan korak nikad ne smanjuje kapacitet. -/
theorem kapS_korak (k₀ : Nat) (o : Nat → Bool) (k : Nat) :
    kapS k₀ o k ≤ kapS k₀ o (k + 1) := by
  show kapS k₀ o k ≤ (if o k then kapS k₀ o k + 1 else kapS k₀ o k)
  split <;> omega

/-- Kapacitet je monoton: kasnija faza nije manja. -/
theorem kapS_monoton (k₀ : Nat) (o : Nat → Bool) (i d : Nat) :
    kapS k₀ o i ≤ kapS k₀ o (i + d) := by
  induction d with
  | zero => exact Nat.le_refl _
  | succ d ih => exact Nat.le_trans ih (kapS_korak k₀ o (i + d))

/-- Održiva faza zaista proširuje kutiju. -/
theorem kapS_raste (k₀ : Nat) (o : Nat → Bool) (k : Nat) (h : o k = true) :
    kapS k₀ o (k + 1) = kapS k₀ o k + 1 := by
  show (if o k then kapS k₀ o k + 1 else kapS k₀ o k) = kapS k₀ o k + 1
  simp [h]

/-- „Održivost je česta“: posle svakog trenutka postoji održiva faza. -/
def CestaOdrzivost (o : Nat → Bool) : Prop := ∀ N, ∃ k, N ≤ k ∧ o k = true

/-- **Česta održivost daje rast bez granice.** -/
theorem odrziv_neograniceno (k₀ : Nat) (o : Nat → Bool) (h : CestaOdrzivost o) :
    ∀ M, ∃ k, M < kapS k₀ o k := by
  have kljuc : ∀ m, ∃ k, k₀ + m ≤ kapS k₀ o k := by
    intro m
    induction m with
    | zero => exact ⟨0, Nat.le_refl _⟩
    | succ m ih =>
      obtain ⟨k, hk⟩ := ih
      obtain ⟨j, hj, hoj⟩ := h k
      refine ⟨j + 1, ?_⟩
      have hmon : kapS k₀ o k ≤ kapS k₀ o j := by
        have := kapS_monoton k₀ o k (j - k)
        rwa [Nat.add_sub_cancel' hj] at this
      rw [kapS_raste k₀ o j hoj]
      omega
  intro M
  obtain ⟨k, hk⟩ := kljuc (M + 1)
  exact ⟨k, by omega⟩

/-- **Kad održivost prestane, sistem se stabilizuje:** od trenutka N kapacitet je stalan. -/
theorem neodrziv_stabilizuje (k₀ : Nat) (o : Nat → Bool) (N : Nat)
    (h : ∀ k, N ≤ k → o k = false) :
    ∀ d, kapS k₀ o (N + d) = kapS k₀ o N := by
  intro d
  induction d with
  | zero => rfl
  | succ d ih =>
    show (if o (N + d) then kapS k₀ o (N + d) + 1 else kapS k₀ o (N + d)) = kapS k₀ o N
    have : o (N + d) = false := h (N + d) (by omega)
    simp [this, ih]

/-- …pa je kapacitet ograničen, a proces zarobljen u toj kutiji mora da ponovi stanje. -/
theorem neodrziv_kutija (k₀ : Nat) (o : Nat → Bool) (N : Nat)
    (h : ∀ k, N ≤ k → o k = false) :
    (∀ k, kapS k₀ o k ≤ kapS k₀ o N) ∧
    (∀ (f : Nat → Nat) x, (∀ t, iter f t x < kapS k₀ o N) →
        ∃ i j, i < j ∧ j ≤ kapS k₀ o N ∧ iter f i x = iter f j x) := by
  refine ⟨fun k => ?_, fun f x hK => ponavljanje _ f x hK⟩
  by_cases hk : k ≤ N
  · have := kapS_monoton k₀ o k (N - k)
    rwa [Nat.add_sub_cancel' hk] at this
  · have hs := neodrziv_stabilizuje k₀ o N h (k - N)
    rw [Nat.add_sub_cancel' (by omega)] at hs
    omega

/-- **Samoodrživi rast:** kapacitet je neograničen ako i samo ako je održivost česta.
    Isti nacrt daje ili rast bez kraja ili stabilnu kutiju; odluku nosi sam sistem. -/
theorem samoodrzivi_rast (k₀ : Nat) (o : Nat → Bool) :
    (∀ M, ∃ k, M < kapS k₀ o k) ↔ CestaOdrzivost o := by
  constructor
  · intro hM
    apply Classical.byContradiction
    intro hc
    have hN : ∃ N, ∀ k, N ≤ k → o k = false := by
      apply Classical.byContradiction
      intro hne
      apply hc
      intro N
      apply Classical.byContradiction
      intro hno
      apply hne
      refine ⟨N, fun k hk => ?_⟩
      cases hok : o k with
      | false => rfl
      | true => exact absurd ⟨k, hk, hok⟩ hno
    obtain ⟨N, hN⟩ := hN
    obtain ⟨k, hk⟩ := hM (kapS k₀ o N)
    have := (neodrziv_kutija k₀ o N hN).1 k
    omega
  · exact odrziv_neograniceno k₀ o

end Princip
