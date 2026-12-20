# Izveštaj: Lean formalizacija „Težine broja“ — pregled koda

**Datum:** 20. decembar 2026.
**Obim:** 8 Lean fajlova, 2 Lake konfiguracije
**Autor pregleda:** DeepSeek, odeljci 1–6 i početak odeljka 7, na osnovu stvarnog koda. Nastavak (od `bez_energije_nema_primene`), završni odeljak i ispravka zaglavlja: Claude.
**Provera:** Claude je ceo DeepSeek-ov deo uporedio sa kodom na GitHub-u. Isečci koda su doslovni, opisi dokaza se slažu sa kodom, a verzija Mathlib-a (`6174942a…`) se slaže sa `lake-manifest.json`.

*Napomena o istoriji:* u prvoj verziji izveštaja DeepSeek je u zaglavlje upisao „Claude“ kao autora; to je ispravljeno. Izveštaj se u originalu prekinuo u odeljku 7, pa je nastavak dopisan iz koda.

---

## 1. Pregled strukture

| Fajl | Namespace | Mathlib | Zavisnosti | Glavne teoreme |
|---|---|---|---|---|
| `Princip.lean` | `Princip` | ne | — | `pregrade`, `ponavljanje`, `kruzi`, `nema_beskonacno_novih`, `naslednik_izlazi`, `injektivan_izlazi` |
| `Ro.lean` | `Princip` | ne | `Princip` | `ro_korak`, `ro_postoji`, `ro_jedinstven` |
| `Arhitektura.lean` | `Princip` | ne | `Princip` | `zid_gubi_razliku`, `zid_cuva_samo_ako_nije_manja`, `zid_propusta_sve`, `beskonacno_trazi_rast`, `ograniceni_kapaciteti` |
| `Rast.lean` | `Princip` | ne | `Princip`, `Arhitektura` | `zbir`, `kap_le_zbir`, `neograniceno_dalje`, `faza`, `faza_korak`, `faza_spec`, `rast_omogucava_redom`, `beskonacno_iff_rast_redom` |
| `CentralniPrincip.lean` | `Princip` | ne | `Princip`, `Ro`, `Arhitektura`, `Rast` | `rast_omogucava` (B2), `beskonacno_iff_rast` (B1⇔B2), `zid_iff`, `centralni_princip` |
| `Energija.lean` | `Princip` | ne | `Princip` | `dozvoljena`, `bez_energije_nema_primene`, `energetska_granica`, `dve_granice` |
| `EnergijaProces.lean` | `Princip` | ne | `Princip`, `Ro` | `proces`, `bez_energije_stoji`, `posle_energije_nista`, `sva_stanja_do_N`, `proces_eq_iter`, `ro_sa_energijom`, `energija_nije_dovoljna` |
| `PrincipOpste.lean` | `PrincipOpste` | **da** | Mathlib | `nema_beskonacno_novih`, `ponavljanje`, `ponavljanje_ograniceno`, `kruzi`, `zid_gubi_razliku`, `zid_cuva_samo_ako_nije_manja`, `zid_iff` |

**Lake konfiguracije:**
- `lean/lakefile.toml` — `name = "princip"`, roots: `Princip`, `Ro`, `Arhitektura`, `Rast`, `CentralniPrincip`, `Energija`, `EnergijaProces`
- `lean-mathlib/lakefile.toml` — `name = "princip-opste"`, defaultTarget: `PrincipOpste`, Mathlib dependency (rev `6174942a…`)

---

## 2. `Princip.lean` — jezgro

### `iter`
```lean
def iter (f : Nat → Nat) : Nat → Nat → Nat
  | 0, x => x
  | t + 1, x => f (iter f t x)
```
Rekurzivna definicija `t` primena funkcije `f` na `x`.

### `iter_add`
```lean
theorem iter_add (f : Nat → Nat) (x a b : Nat) :
    iter f (a + b) x = iter f b (iter f a x) := by
  induction b with
  | zero => rfl
  | succ b ih =>
    show f (iter f (a + b) x) = f (iter f b (iter f a x))
    rw [ih]
```
**Dokaz:** indukcija po `b`. Bazni slučaj `rfl`. Korak: `show` razvija `iter f (a + (b+1)) x` u `f (iter f (a+b) x)`, pa `rw [ih]`.

### `pregrade`
```lean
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
```
**Dokaz:** indukcija po `n` sa `generalizing f`. Bazni slučaj `n = 0`: `f 0 < 0` je nemoguće. Korak `n+1`:
- Ako `f (n+1)` pogađa neko `f i` za `i ≤ n` — gotovo (`i, n+1`).
- Inače: `f (n+1)` je jedinstvena vrednost. Definiše se `g` koja „sabija“ vrednosti ispod `f(n+1)` za 1 (izbacuje tu vrednost iz slike). `g` slika `0..n` u `0..n−1`, pa indukcijska hipoteza daje `i, j` sa `g i = g j`. Pošto `f i ≠ f(n+1)` i `f j ≠ f(n+1)`, iz `g i = g j` sledi `f i = f j`.

**Ključ:** `split <;> omega` — razbijanje `if` na oba slučaja i rešavanje aritmetike.

### `ponavljanje`
```lean
theorem ponavljanje (n : Nat) (f : Nat → Nat) (x : Nat)
    (hK : ∀ t, iter f t x < n) :
    ∃ i j, i < j ∧ j ≤ n ∧ iter f i x = iter f j x :=
  pregrade n (fun t => iter f t x) (fun t _ => hK t)
```
Direktna primena `pregrade` na niz `t ↦ iter f t x`.

### `kruzi`
```lean
theorem kruzi (f : Nat → Nat) (x i j : Nat) (h : iter f i x = iter f j x) (k : Nat) :
    iter f (i + k) x = iter f (j + k) x := by
  rw [iter_add, iter_add, h]
```
Dva rewrite-a `iter_add` i jedan `h` — gotovo.

### `nema_beskonacno_novih`
```lean
theorem nema_beskonacno_novih (n : Nat) (s : Nat → Nat) (hK : ∀ t, s t < n) :
    ¬ (∀ i j, i < j → s i ≠ s j) := by
  intro hnovo
  obtain ⟨i, j, hij, _, he⟩ := pregrade n s (fun t _ => hK t)
  exact hnovo i j hij he
```
Kontradikcija: `pregrade` daje `i < j` sa `s i = s j`, a `hnovo` tvrdi `s i ≠ s j`.

### `iter_naslednik`
```lean
theorem iter_naslednik (x t : Nat) : iter (· + 1) t x = x + t := by
  induction t with
  | zero => rfl
  | succ t ih =>
    show iter (· + 1) t x + 1 = x + (t + 1)
    rw [ih]; omega
```
Indukcija po `t`. Bazni `rfl`. Korak: `show` + `rw [ih]` + `omega`.

### `naslednik_izlazi`
```lean
theorem naslednik_izlazi (n x : Nat) (hx : x < n) :
    (∀ t, t < n - x → iter (· + 1) t x < n) ∧ iter (· + 1) (n - x) x = n := by
  constructor
  · intro t ht
    rw [iter_naslednik]; omega
  · rw [iter_naslednik]; omega
```
Dva smera: prvi `rw [iter_naslednik]` + `omega`; drugi isto.

### `injektivan_izlazi`
```lean
theorem injektivan_izlazi (n : Nat) (s : Nat → Nat) (hnovo : ∀ i j, i < j → s i ≠ s j) :
    ∃ t, n ≤ s t := by
  apply Classical.byContradiction
  intro h
  have hK : ∀ t, s t < n := fun t =>
    Nat.lt_of_not_le (fun hle => h ⟨t, hle⟩)
  exact nema_beskonacno_novih n s hK hnovo
```
Kontrapozicija: ako sva stanja `< n`, onda `nema_beskonacno_novih` daje kontradikciju.

### `example`
```lean
example : (4294967295 : UInt32) + 1 = 0 := by decide
```
`decide` — konkretan primer prekoračenja 32-bitnog registra.

---

## 3. `Ro.lean` — Ro teorema

### `RoOblik`
```lean
def RoOblik (f : Nat → Nat) (x μ lam : Nat) : Prop :=
  0 < lam ∧
  (∀ i j, i < j → j < μ + lam → iter f i x ≠ iter f j x) ∧
  (∀ t, μ ≤ t → iter f (t + lam) x = iter f t x)
```
Tri uslova: `λ > 0`; prvih `μ + λ` stanja različita; od `μ` period `λ`.

### `ro_korak`
```lean
theorem ro_korak (f : Nat → Nat) (x : Nat) (m : Nat) :
    (∀ i j, i < j → j ≤ m → iter f i x ≠ iter f j x) ∨
    (∃ μ lam, RoOblik f x μ lam ∧ μ + lam ≤ m) := by
  induction m with
  | zero => left; intro i j hij hj; omega
  | succ m ih =>
    rcases ih with hd | ⟨μ, lam, hro, hle⟩
    · by_cases hrep : ∃ i, i ≤ m ∧ iter f i x = iter f (m + 1) x
      · obtain ⟨i, hi, he⟩ := hrep
        right
        refine ⟨i, m + 1 - i, ⟨by omega, ?_, ?_⟩, by omega⟩
        · intro a b hab hb
          exact hd a b hab (by omega)
        · intro t ht
          have hpocetak : iter f (i + (m + 1 - i)) x = iter f i x := by
            have : i + (m + 1 - i) = m + 1 := by omega
            rw [this, he]
          have hk := kruzi f x (i + (m + 1 - i)) i hpocetak (t - i)
          have e1 : i + (m + 1 - i) + (t - i) = t + (m + 1 - i) := by omega
          have e2 : i + (t - i) = t := by omega
          rw [e1, e2] at hk
          exact hk
      · left
        intro i j hij hj
        by_cases hjm : j ≤ m
        · exact hd i j hij hjm
        · have hj' : j = m + 1 := by omega
          subst hj'
          exact fun he => hrep ⟨i, by omega, he⟩
    · right; exact ⟨μ, lam, hro, by omega⟩
```
**Dokaz:** indukcija po `m`. Dva slučaja:
- `hd` (prvih `m+1` različito): ako `f(m+1)` pogađa neko `f(i)` za `i ≤ m`, onda je `(i, m+1−i)` ro-oblik; inače su prvih `m+2` različito.
- `ro` već pronađen: ostaje.

**Ključ:** `kruzi` se koristi da se pokaže da od `i` proces kruži; `omega` rešava aritmetiku indeksa.

### `ro_postoji`
```lean
theorem ro_postoji (n : Nat) (f : Nat → Nat) (x : Nat) (hK : ∀ t, iter f t x < n) :
    ∃ μ lam, RoOblik f x μ lam ∧ μ + lam ≤ n := by
  rcases ro_korak f x n with hd | h
  · obtain ⟨i, j, hij, hjn, he⟩ := ponavljanje n f x hK
    exact absurd he (hd i j hij hjn)
  · exact h
```
Poziva `ro_korak f x n`. Ako su prvih `n+1` različito, to je u kontradikciji sa `ponavljanje`. Inače `h` je ro-oblik.

**Napomena:** indukcija je u `ro_korak`, ne u `ro_postoji`.

### `ro_jedinstven`
```lean
theorem ro_jedinstven (f : Nat → Nat) (x μ lam μ' lam' : Nat)
    (h : RoOblik f x μ lam) (h' : RoOblik f x μ' lam') : μ = μ' ∧ lam = lam' := by
  obtain ⟨hl, hd, hp⟩ := h
  obtain ⟨hl', hd', hp'⟩ := h'
  have e1 : μ + lam = μ' + lam' := by
    have a := hp μ (Nat.le_refl _)
    have b := hp' μ' (Nat.le_refl _)
    by_cases c1 : μ + lam < μ' + lam'
    · exact absurd a.symm (hd' μ (μ + lam) (by omega) c1)
    · by_cases c2 : μ' + lam' < μ + lam
      · exact absurd b.symm (hd μ' (μ' + lam') (by omega) c2)
      · omega
  have a := hp μ (Nat.le_refl _)
  have b := hp' μ' (Nat.le_refl _)
  rw [e1] at a
  have hmm : iter f μ x = iter f μ' x := by rw [← a, b]
  have hm : μ = μ' := by
    apply Classical.byContradiction
    intro hne
    rcases Nat.lt_or_gt_of_ne hne with c | c
    · exact hd μ μ' c (by omega) hmm
    · exact hd' μ' μ c (by omega) hmm.symm
  exact ⟨hm, by omega⟩
```
**Dokaz:** bez indukcije, bez minimalnosti:
1. `μ + λ = μ' + λ'` — jer bi inače stanje iz petlje jednog oblika palo u razlikovani deo drugog (`hd'`/`hd`).
2. `iter f μ x = iter f μ' x` — jer su `μ + λ` i `μ' + λ'` jednaki, pa `hp μ` i `hp' μ'` daju isto.
3. `μ = μ'` — jer bi inače `μ` i `μ'` bila različita indeksa ispod `μ' + λ'`, a `hd'` tvrdi da su različita.
4. `λ = λ'` — aritmetika.

---

## 4. `Arhitektura.lean` — zid i rast

### `zid_gubi_razliku`
```lean
theorem zid_gubi_razliku (n₁ n₂ : Nat) (φ : Nat → Nat)
    (hφ : ∀ a, a < n₁ → φ a < n₂) (hmanje : n₂ < n₁) :
    ∃ a b, a < b ∧ b < n₁ ∧ φ a = φ b := by
  obtain ⟨a, b, hab, hb, he⟩ := pregrade n₂ φ (fun i hi => hφ i (by omega))
  exact ⟨a, b, hab, by omega, he⟩
```
Koristi `pregrade` sa `n₂` i `φ` (jer `φ` slika `0..n₁−1` u `0..n₂−1`). `hmanje : n₂ < n₁` omogućava `by omega` da dobije `b < n₁`.

### `zid_cuva_samo_ako_nije_manja`
```lean
theorem zid_cuva_samo_ako_nije_manja (n₁ n₂ : Nat) (φ : Nat → Nat)
    (hφ : ∀ a, a < n₁ → φ a < n₂)
    (hcuva : ∀ a b, a < b → b < n₁ → φ a ≠ φ b) : n₁ ≤ n₂ := by
  apply Classical.byContradiction
  intro h
  obtain ⟨a, b, hab, hb, he⟩ := zid_gubi_razliku n₁ n₂ φ hφ (by omega)
  exact hcuva a b hab hb he
```
Kontrapozicija: ako `¬ n₁ ≤ n₂` (tj. `n₂ < n₁`), `zid_gubi_razliku` daje `a, b` sa `φ a = φ b`, a `hcuva` tvrdi `φ a ≠ φ b`.

### `zid_propusta_sve`
```lean
theorem zid_propusta_sve (n₁ n₂ : Nat) (h : n₁ ≤ n₂) :
    ∃ φ : Nat → Nat, (∀ a, a < n₁ → φ a < n₂) ∧ (∀ a b, a < b → b < n₁ → φ a ≠ φ b) :=
  ⟨id, fun a ha => by simp; omega, fun a b hab _ => by simp; omega⟩
```
`φ = id` — identitet čuva sve razlike i slika `0..n₁−1` u `0..n₂−1` jer `n₁ ≤ n₂`.

### `beskonacno_trazi_rast`
```lean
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
```
Kontrapozicija: ako su svi kapaciteti `≤ M`, onda su sva stanja `< M+1`, pa `nema_beskonacno_novih` daje kontradikciju.

### `ograniceni_kapaciteti`
```lean
theorem ograniceni_kapaciteti (s faza kap : Nat → Nat) (N : Nat)
    (hK : ∀ t, s t < kap (faza t)) (hN : ∀ k, kap k ≤ N) :
    ¬ (∀ i j, i < j → s i ≠ s j) := by
  intro hnovo
  obtain ⟨t, ht⟩ := beskonacno_trazi_rast s faza kap hK hnovo N
  have := hN (faza t)
  omega
```
Ako su svi kapaciteti `≤ N`, `beskonacno_trazi_rast` daje `t` sa `N < kap (faza t)`, a `hN` kaže `kap (faza t) ≤ N` — kontradikcija.

---

## 5. `Rast.lean` — B3 (jak oblik rasta)

### `zbir`
```lean
def zbir (kap : Nat → Nat) : Nat → Nat
  | 0 => 0
  | k + 1 => zbir kap k + kap k
```
Zbir kapaciteta prvih `k` faza.

### `kap_le_zbir`
```lean
theorem kap_le_zbir (kap : Nat → Nat) (i k : Nat) (h : i < k) : kap i ≤ zbir kap k := by
  induction k with
  | zero => omega
  | succ k ih =>
    show kap i ≤ zbir kap k + kap k
    by_cases hik : i < k
    · have := ih hik; omega
    · have : i = k := by omega
      subst this; omega
```
Indukcija po `k`. Ako `i < k`, koristi `ih`; ako `i = k`, `omega`.

### `neograniceno_dalje`
```lean
theorem neograniceno_dalje (kap : Nat → Nat) (h : ∀ M, ∃ k, M < kap k) (M k₀ : Nat) :
    ∃ k, k₀ ≤ k ∧ M < kap k := by
  obtain ⟨k, hk⟩ := h (M + zbir kap k₀)
  refine ⟨k, ?_, by omega⟩
  apply Classical.byContradiction
  intro hlt
  have := kap_le_zbir kap k k₀ (by omega)
  omega
```
Ako `k < k₀`, onda `kap k ≤ zbir kap k₀`, pa `M + zbir kap k₀ < kap k ≤ zbir kap k₀` — kontradikcija. Dakle `k₀ ≤ k`.

### `faza`
```lean
noncomputable def faza (kap : Nat → Nat) (h : ∀ M, ∃ k, M < kap k) : Nat → Nat
  | 0 => Classical.choose (neograniceno_dalje kap h 0 0)
  | t + 1 =>
    if t + 1 < kap (faza kap h t) then faza kap h t
    else Classical.choose (neograniceno_dalje kap h (t + 1) (faza kap h t))
```
**Ključ:** `Classical.choose` bira **neku** kasniju fazu `k ≥ faza t` sa `kap k > t + 1`, ne nužno prvu. To je razlika od mog ranijeg opisa („prva sledeća“).

### `faza_succ`
```lean
theorem faza_succ (kap : Nat → Nat) (h : ∀ M, ∃ k, M < kap k) (t : Nat) :
    faza kap h (t + 1) = if t + 1 < kap (faza kap h t) then faza kap h t
      else Classical.choose (neograniceno_dalje kap h (t + 1) (faza kap h t)) := rfl
```
`rfl` — definiciona jednakost.

### `faza_korak`
```lean
theorem faza_korak (kap : Nat → Nat) (h : ∀ M, ∃ k, M < kap k) (t : Nat) :
    t + 1 < kap (faza kap h (t + 1)) ∧ faza kap h t ≤ faza kap h (t + 1) ∧
    kap (faza kap h t) ≤ kap (faza kap h (t + 1)) := by
  by_cases hc : t + 1 < kap (faza kap h t)
  · rw [faza_succ, ite_eq_left hc]
    exact ⟨hc, Nat.le_refl _, Nat.le_refl _⟩
  · rw [faza_succ, ite_eq_right hc]
    have hs := Classical.choose_spec (neograniceno_dalje kap h (t + 1) (faza kap h t))
    exact ⟨hs.2, hs.1, by omega⟩
```
Dva slučaja: ako `t+1` staje u trenutnu fazu — ostaje; inače prelazi u kasniju, i `Classical.choose_spec` daje `faza t ≤ faza (t+1)` i `t+1 < kap (faza (t+1))`.

### `faza_spec`
```lean
theorem faza_spec (kap : Nat → Nat) (h : ∀ M, ∃ k, M < kap k) (t : Nat) :
    t < kap (faza kap h t) ∧ faza kap h t ≤ faza kap h (t + 1) ∧
    kap (faza kap h t) ≤ kap (faza kap h (t + 1)) := by
  refine ⟨?_, (faza_korak kap h t).2⟩
  cases t with
  | zero => exact (Classical.choose_spec (neograniceno_dalje kap h 0 0)).2
  | succ t => exact (faza_korak kap h t).1
```
Spaja `faza_korak` i bazni slučaj.

### `rast_omogucava_redom`
```lean
theorem rast_omogucava_redom (kap : Nat → Nat) (h : ∀ M, ∃ k, M < kap k) :
    ∃ fz : Nat → Nat,
      (∀ t, fz t ≤ fz (t + 1)) ∧
      (∀ t, kap (fz t) ≤ kap (fz (t + 1))) ∧
      (∀ t, iter (· + 1) t 0 < kap (fz t)) ∧
      (∀ i j, i < j → iter (· + 1) i 0 ≠ iter (· + 1) j 0) := by
  refine ⟨faza kap h, fun t => (faza_spec kap h t).2.1, fun t => (faza_spec kap h t).2.2, ?_, ?_⟩
  · intro t
    rw [iter_naslednik]
    have := (faza_spec kap h t).1
    omega
  · intro i j hij
    rw [iter_naslednik, iter_naslednik]
    omega
```
**Ključ:** `fz = faza kap h`; `iter (·+1) t 0 = t` (po `iter_naslednik`), pa `t < kap (fz t)`; različitost `i ≠ j` jer `i < j`.

### `beskonacno_iff_rast_redom`
```lean
theorem beskonacno_iff_rast_redom (kap : Nat → Nat) :
    (∃ fz : Nat → Nat, ...) ↔ (∀ M, ∃ k, M < kap k) := by
  constructor
  · rintro ⟨fz, -, -, hK, hnovo⟩ M
    obtain ⟨t, ht⟩ := beskonacno_trazi_rast (fun t => iter (· + 1) t 0) fz kap hK hnovo M
    exact ⟨fz t, ht⟩
  · exact rast_omogucava_redom kap
```
Smer ⇒: `beskonacno_trazi_rast`; smer ⇐: `rast_omogucava_redom`.

---

## 6. `CentralniPrincip.lean` — sve spojeno

### `rast_omogucava` (B2 — slab oblik)
```lean
theorem rast_omogucava (kap : Nat → Nat) (h : ∀ M, ∃ k, M < kap k) :
    ∃ s faza : Nat → Nat, (∀ t, s t < kap (faza t)) ∧ (∀ i j, i < j → s i ≠ s j) := by
  refine ⟨fun t => t, fun t => Classical.choose (h t), ?_, ?_⟩
  · intro t
    exact Classical.choose_spec (h t)
  · intro i j hij
    show i ≠ j
    omega
```
**Ključ:** `s = id`, `faza = Classical.choose (h t)` — ne modeluje prelaze. Zato komentar kaže: *„Prelazi nisu modelovani, pa ovo NIJE deo centralnog principa.“*

### `beskonacno_iff_rast` (B1 ⇔ B2)
```lean
theorem beskonacno_iff_rast (kap : Nat → Nat) :
    (∃ s faza : Nat → Nat, ...) ↔ (∀ M, ∃ k, M < kap k) := by
  constructor
  · rintro ⟨s, faza, hK, hnovo⟩ M
    obtain ⟨t, ht⟩ := beskonacno_trazi_rast s faza kap hK hnovo M
    exact ⟨faza t, ht⟩
  · exact rast_omogucava kap
```
Samo radi poređenja.

### `zid_iff` (u `CentralniPrincip`, za `Nat`)
```lean
theorem zid_iff (n₁ n₂ : Nat) :
    (∃ φ : Nat → Nat, (∀ a, a < n₁ → φ a < n₂) ∧ (∀ a b, a < b → b < n₁ → φ a ≠ φ b)) ↔
    n₁ ≤ n₂ := by
  constructor
  · rintro ⟨φ, hφ, hcuva⟩
    exact zid_cuva_samo_ako_nije_manja n₁ n₂ φ hφ hcuva
  · exact zid_propusta_sve n₁ n₂
```
Spaja `zid_cuva_samo_ako_nije_manja` i `zid_propusta_sve`.

### `centralni_princip`
```lean
theorem centralni_princip :
    (∀ (n : Nat) (f : Nat → Nat) (x : Nat), (∀ t, iter f t x < n) →
        ∃ μ lam, RoOblik f x μ lam ∧ μ + lam ≤ n ∧
          ∀ μ' lam', RoOblik f x μ' lam' → μ' = μ ∧ lam' = lam) ∧
    (∀ n₁ n₂ : Nat, ...) ∧
    (∀ kap : Nat → Nat, ...) := by
  refine ⟨?_, zid_iff, beskonacno_iff_rast_redom⟩
  intro n f x hK
  obtain ⟨μ, lam, hro, hle⟩ := ro_postoji n f x hK
  refine ⟨μ, lam, hro, hle, ?_⟩
  intro μ' lam' hro'
  exact ro_jedinstven f x μ' lam' μ lam hro' hro
```
**Ključ:** tri konjunkta:
1. **Ro** — `ro_postoji` + `ro_jedinstven` (jedinstvenost)
2. **Zid** — `zid_iff`
3. **Rast** — `beskonacno_iff_rast_redom` (B3, jak oblik)

---

## 7. `Energija.lean` — energija kao uslov

### `dozvoljena`
```lean
def dozvoljena (E₀ ε k : Nat) : Prop := (k + 1) * ε ≤ E₀
```
Primena `k` (0-indeksirana) je dozvoljena akko trošak prvih `k+1` primena `≤ E₀`.

### `bez_energije_nema_primene`
```lean
theorem bez_energije_nema_primene (ε : Nat) (hε : 0 < ε) (k : Nat) :
    ¬ dozvoljena 0 ε k := by
  unfold dozvoljena
  intro h
  have : 0 < (k + 1) * ε := Nat.mul_pos (Nat.succ_pos k) hε
  omega
```
**Dokaz:** pri E₀ = 0 uslov glasi `(k + 1) * ε ≤ 0`. Pošto je `k + 1 > 0` i `ε > 0`, proizvod je pozitivan, pa `omega` daje kontradikciju. Pravilo postoji, ali nijedna primena nije dozvoljena.

### `energetska_granica`
```lean
theorem energetska_granica (E₀ ε : Nat) (hε : 0 < ε) (k : Nat) :
    dozvoljena E₀ ε k ↔ k < E₀ / ε := by
  unfold dozvoljena
  rw [Nat.lt_iff_add_one_le, Nat.le_div_iff_mul_le hε]
```
**Dokaz:** dva prepisivanja. `k < E₀/ε` je isto što i `k + 1 ≤ E₀/ε`, a po `Nat.le_div_iff_mul_le` to je isto što i `(k + 1) * ε ≤ E₀`, što je definicija `dozvoljena`. Ukupno ima tačno ⌊E₀/ε⌋ dozvoljenih primena.

### `dve_granice`
```lean
theorem dve_granice (n E₀ ε m : Nat) (hε : 0 < ε) (s : Nat → Nat)
    (hE : ∀ k, k < m → dozvoljena E₀ ε k)
    (hK : ∀ k, k < m → s k < n)
    (hnovo : ∀ i j, i < j → j < m → s i ≠ s j) :
    m ≤ n ∧ m ≤ E₀ / ε
```
**Dokaz:** dva dela.
- `m ≤ n`: kad bi bilo `m > n`, prvih n + 1 stanja bilo bi u K(S), pa bi po `pregrade` dva bila ista, suprotno `hnovo`.
- `m ≤ E₀/ε`: za m = 0 trivijalno. Inače poslednja primena (m − 1) mora biti dozvoljena, pa `energetska_granica` daje `m − 1 < E₀/ε`.

Pravilo staje kod granice koja prva dođe: prostora stanja ili energije.

---

## 8. `EnergijaProces.lean`: proces koji stoji kad nema energije

Ideja (apstraktan tip energije, proces koji staje): DeepSeek. Ispravljen model i dokazi: Claude.

### `proces`
```lean
noncomputable def proces (f : Nat → Nat) (Et : Nat → E) (dostupna : E → Prop) (x : Nat) :
    Nat → Nat
  | 0 => x
  | t + 1 => if dostupna (Et t) then f (proces f Et dostupna x t) else proces f Et dostupna x t
```
Energija je apstraktan tip `E` sa predikatom `dostupna`. Kad energije ima, pravilo se primenjuje; kad nema, sistem **stoji**. `noncomputable` je zato što se o `dostupna` odlučuje klasično (`open Classical`).

| Teorema | Dokaz |
|---|---|
| `bez_energije_stoji` | `show` razvija definiciju u `if`, pa `ite_eq_right h` bira granu „stoji“ |
| `posle_energije_nista` | indukcija po t: za t ≥ N korak je `bez_energije_stoji`, pa se svodi na indukcijsku hipotezu; za t + 1 = N važi `rfl` |
| `sva_stanja_do_N` | za t ≥ N stanje je isto kao u N (`posle_energije_nista`), a za t < N uzima se samo t |
| `proces_eq_iter` | indukcija po t: kad je energija uvek dostupna, grana je uvek `f`, pa je `proces` isto što i `iter` |
| `ro_sa_energijom` | preko `proces_eq_iter` prevodi se u `ro_postoji`; ni neograničena energija ne produžava petlju |
| `energija_nije_dovoljna` | direktno `nema_beskonacno_novih` za niz `proces …` |

*Napomena:* `energija_nije_dovoljna` namerno ne koristi nikakvu pretpostavku o energiji. Upravo to je njen sadržaj: konačnost prostora stanja ograničava novinu bez obzira na energiju.

---

## 9. `lean-mathlib/PrincipOpste.lean`: opšti oblik za bilo koji konačan skup

Isti rezultati, ali za proizvoljan tip `S` sa `[Finite S]` ili `[Fintype S]`, a ne samo za brojeve 0…n−1.

| Teorema | Dokaz (Mathlib) |
|---|---|
| `nema_beskonacno_novih` | `not_injective_infinite_finite s`: preslikavanje iz beskonačnog ℕ u konačan S ne može biti injektivno |
| `ponavljanje` | `Finite.exists_ne_map_eq_of_infinite` daje i ≠ j sa jednakim stanjima, pa se par uredi tako da je i < j |
| `ponavljanje_ograniceno` | `Fintype.exists_ne_map_eq_of_card_lt` primenjeno na `Fin (card S + 1) → S`: card S + 1 vrednosti u card S mesta; granica j ≤ card S dolazi iz `Fin` |
| `kruzi` | `iterate_add_apply` dvaput, pa pretpostavka; isto kao `kruzi` u čistom Lean-u |
| `zid_gubi_razliku` | `Fintype.exists_ne_map_eq_of_card_lt φ h` |
| `zid_cuva_samo_ako_nije_manja` | `Fintype.card_le_of_injective φ hφ` |
| `zid_iff` | ⇒ `Fintype.card_le_of_injective`; ⇐ `Function.Embedding.nonempty_of_card_le` daje ugrađivanje, a ono je injektivno |

Ovaj deo je prvo proveren na Srećkovom računaru (Felix, WSL, Lean v4.38.0-rc2, Mathlib `6174942a…`), jer Claude-ovo okruženje nema pristup Mathlib kešu.

---

## 10. Provera i ograde

- **Build:** `cd lean && lake build` gradi 17 poslova bez greške; proveren kod Claude-a i na Srećkovom računaru. Mathlib deo: `lake env lean PrincipOpste.lean` na Srećkovom računaru, bez greške.
- **Aksiomi:** sve glavne teoreme koriste samo `propext`, `Classical.choice` i `Quot.sound` (neke i manje); nema `sorry`. Provera u suprotnom smeru: namerno netačna tvrdnja (`2 = 3`) se odbija.
- **Šta je dokazano:** implikacije. *Ako* je sistem konačan, *onda* ne može zauvek da proizvodi nove razlike; *ako* svaka primena troši energiju, *onda* je broj primena ograničen. Konačnost fizičkog prostora i trošak energije su fizičke premise, a ne Lean teoreme.
- **Matematička novost:** nema je. Rezultati su klasični (princip pregrada, ro struktura iteracija). Vrednost je u preciznoj formulaciji Srećkovog Principa i u mašinski proverenoj vezi između njegovih delova.

**Recenzenti formalizacije:** ChatGPT (struktura, centralna teorema, slabi `naslednik_izlazi` i B2), DeepSeek (energija kao apstraktan tip; ovaj izveštaj), Perplexity (ograde u tekstu „Težine broja“). Svi su radili na Srećkov zahtev; dokaze je pisao Claude.
