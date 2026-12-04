import Green28R02

noncomputable section
open Polynomial Finset Green28

namespace Green28R03

abbrev Bit (x : ℝ) : Prop := x = 0 ∨ x = 1

theorem bound_of_bit {x : ℝ} (b : Bit x) : x ≤ 1 := by
  rcases b with e | e <;> simp [e]

theorem cut_bin (F : Poly) (g : ℕ → Prop) (b : Binary F) : Binary (cut F g) := by
  intro n
  by_cases hn : g n <;> simp [hn, b n]

theorem cut_nn (F : Poly) (g : ℕ → Prop) (a : Nonneg F) : Nonneg (cut F g) := by
  intro n
  by_cases hn : g n <;> simp [hn, a n]

theorem cut_ub (F : Poly) (g : ℕ → Prop) (a : ∀ n, F.coeff n ≤ 1) (n : ℕ) :
    (cut F g).coeff n ≤ 1 := by
  by_cases hn : g n <;> simp [hn, a n]

theorem prefix_deg (F : Poly) (t : ℕ) : (cut F (· ≤ t)).natDegree ≤ t := by
  apply natDegree_le_iff_coeff_eq_zero.mpr
  intro n hn
  simp [show ¬ n ≤ t by omega]

theorem prefix_nz (F : Poly) (t : ℕ) (u : F.coeff 0 = 1) : cut F (· ≤ t) ≠ 0 := by
  intro e
  have h := congrArg (fun G : Poly => G.coeff 0) e
  simp [u] at h

theorem prefix_top (F : Poly) (t : ℕ) (u : F.coeff 0 = 1) :
    F.coeff (cut F (· ≤ t)).natDegree ≠ 0 := by
  let U := cut F (· ≤ t)
  have z : U.coeff U.natDegree ≠ 0 := by
    rw [coeff_natDegree]
    exact leadingCoeff_ne_zero.mpr (prefix_nz F t u)
  exact (show U.coeff U.natDegree = F.coeff U.natDegree by
    rw [show U.coeff U.natDegree = (cut F (· ≤ t)).coeff U.natDegree from rfl,
      coeff_cut, if_pos (prefix_deg F t)]) ▸ z

theorem monic_prefix_factors (A B : Poly) (p q : ℕ) (ha : Nonneg A) (hb : Nonneg B)
    (a0 : A.coeff 0 = 1) (b0 : B.coeff 0 = 1) (ua : ∀ i, A.coeff i ≤ 1)
    (ub : ∀ i, B.coeff i ≤ 1) (bc : Binary (cut A (· ≤ p) * cut B (· ≤ q))) :
    (cut A (· ≤ p)).Monic ∧ (cut B (· ≤ q)).Monic := by
  let U := cut A (· ≤ p)
  let V := cut B (· ≤ q)
  have e := bc (U.natDegree + V.natDegree)
  change Bit ((U*V).coeff (U.natDegree+V.natDegree)) at e
  rw [coeff_mul_degree_add_degree] at e
  have z := mul_ne_zero (leadingCoeff_ne_zero.mpr (prefix_nz A p a0))
    (leadingCoeff_ne_zero.mpr (prefix_nz B q b0))
  exact one_pair (cut_nn A _ ha U.natDegree) (cut_nn B _ hb V.natDegree)
    (cut_ub A _ ua _) (cut_ub B _ ub _) (e.resolve_left z)

theorem linear_prefix_binary (A : Poly) (p : ℕ) (small : p ≤ 1)
    (ma : (cut A (· ≤ p)).Monic) (a0 : A.coeff 0 = 1) : Binary (cut A (· ≤ p)) := by
  intro n
  by_cases z : n = 0
  · simp [z,a0]
  by_cases top : n = (cut A (· ≤ p)).natDegree
  · exact Or.inr (top ▸ ma.coeff_natDegree)
  · exact Or.inl (coeff_eq_zero_of_natDegree_lt (by have := prefix_deg A p; omega))

/-- A coefficient with a single possibly nonzero pair equals its contribution. -/
theorem coeff_single_pair (A B : Poly) (i j : ℕ)
    (h : ∀ u v, u+v=i+j → A.coeff u ≠ 0 → B.coeff v ≠ 0 → u=i) :
    (A*B).coeff (i+j) = A.coeff i * B.coeff j := by
  classical
  rw [coeff_mul]
  apply Finset.sum_eq_single (i,j)
  · rintro ⟨u,v⟩ mem ne
    have eq := Finset.mem_antidiagonal.mp mem
    by_cases au : A.coeff u = 0
    · simp [au]
    by_cases bv : B.coeff v = 0
    · simp [bv]
    have ui := h u v eq au bv
    exact False.elim (ne (Prod.ext ui (by simpa [ui] using eq)))
  · simp

/-- When one unit pair already fills a binary coefficient all other pairs there vanish. -/
theorem unit_pair_unique (A B : Poly) (ha : Nonneg A) (hb : Nonneg B)
    (bf : Binary (A*B)) (i j u v : ℕ) (ai : A.coeff i = 1) (bj : B.coeff j = 1)
    (au : A.coeff u ≠ 0) (bv : B.coeff v ≠ 0) (eq : u+v=i+j) : u=i := by
  classical
  by_contra ne
  let D := Finset.antidiagonal (i+j)
  let f := fun z : ℕ × ℕ => A.coeff z.1 * B.coeff z.2
  have ij : (i,j) ∈ D := Finset.mem_antidiagonal.mpr rfl
  have uv : (u,v) ∈ D.erase (i,j) := Finset.mem_erase.mpr
    ⟨fun h => ne (congrArg Prod.fst h), Finset.mem_antidiagonal.mpr eq⟩
  have rest := Finset.single_le_sum (f := f) (fun z _ => mul_nonneg (ha _) (hb _)) uv
  have sum := Finset.sum_erase_add D f ij
  have unit : f (i,j) = 1 := by simp [f,ai,bj]
  have pos : 0 < f (u,v) := mul_pos (lt_of_le_of_ne (ha _) au.symm)
    (lt_of_le_of_ne (hb _) bv.symm)
  have le := bound_of_bit (bf (i+j))
  rw [coeff_mul] at le
  change ∑ z ∈ D, f z ≤ 1 at le
  linarith

structure Frame (A B : Poly) (h p : ℕ) : Prop where
  ma : A.Monic
  mb : B.Monic
  ha : Nonneg A
  hb : Nonneg B
  bf : Binary (A*B)
  a0 : A.coeff 0 = 1
  b0 : B.coeff 0 = 1
  da : A.natDegree = 3*h+1+p
  db : B.natDegree+p = 2*h+1
  gap : ∀ n, (A*B).coeff n ≠ 0 → n ≤ 2*h+1 ∨ 3*h+1 ≤ n

def Crossing (A B : Poly) (h : ℕ) : Prop :=
  ∃ i, A.coeff i ≠ 0 ∧ i ≤ 2*h+1 ∧ 3*h+1 ≤ i+B.natDegree

namespace Frame
variable {A B : Poly} {h p : ℕ} (c : Frame A B h p)
include c

theorem ua : ∀ i, A.coeff i ≤ 1 := coeff_bound A B c.mb c.ha c.hb c.bf
theorem ub : ∀ i, B.coeff i ≤ 1 := coeff_bound B A c.ma c.hb c.ha (by
  rw [mul_comm B A]; exact c.bf)
theorem atM : A.coeff (3*h+1+p) = 1 := c.da ▸ c.ma.coeff_natDegree
theorem bt : B.coeff B.natDegree = 1 := c.mb.coeff_natDegree
theorem df : (A*B).natDegree = 5*h+2 := by
  rw [c.ma.natDegree_mul c.mb,c.da]
  have := c.db
  omega
theorem incl (i j : ℕ) (ai : A.coeff i ≠ 0) (bj : B.coeff j ≠ 0) :
    i+j ≤ 2*h+1 ∨ 3*h+1 ≤ i+j := c.gap (i+j) (nonzero_sum A B c.ha c.hb ai bj)

theorem closed (off : ¬ Crossing A B h) (low : Fair (cut (A*B) (· ≤ 2*h+1))) :
    Binary B := by
  let d := 2*h+1
  have eq : cut (A*B) (· ≤ d) = cut A (· ≤ d) * B := by
    have e := cut_mul A B (· ≤ d) (· ≤ d) (fun _ => True) (by
      intro i j ai bj
      have incl := c.incl i j ai bj
      have jb := le_natDegree_of_ne_zero bj
      constructor
      · intro hh
        exact ⟨by omega, trivial⟩
      · rintro ⟨id,_⟩
        by_contra! ex
        apply off
        exact ⟨i,ai,id,by dsimp [d] at ex; omega⟩)
    have eB : cut B (fun _ => True) = B := by ext; simp
    simpa only [eB] using e
  have eqB : cut B (· ≤ B.natDegree) = B := by
    ext n
    by_cases nB : n ≤ B.natDegree
    · simp [nB]
    · simp [nB,coeff_eq_zero_of_natDegree_lt (p := B) (by omega : B.natDegree<n)]
  have bc : Binary (cut A (· ≤ d) * cut B (· ≤ B.natDegree)) := by
    rw [eqB,← eq]
    exact cut_bin _ _ c.bf
  have m := (monic_prefix_factors _ _ _ _ c.ha c.hb c.a0 c.b0 c.ua c.ub bc).1
  exact (low _ B m c.mb (cut_nn _ _ c.ha) c.hb eq.symm).2

end Frame

structure Bands (A B : Poly) (h p s q : ℕ) : Prop where
  sq : s+q = 2*h+1
  budget : p+q ≤ h+1
  pos : 0 < p+q
  aS : A.coeff s ≠ 0
  aBand : ∀ i, A.coeff i ≠ 0 → i ≤ p ∨ (h+p ≤ i ∧ i ≤ s) ∨ 3*h+1 ≤ i
  bBand : ∀ j, B.coeff j ≠ 0 → j ≤ q ∨ h+q ≤ j

theorem Frame.bands {A B : Poly} {h p : ℕ} (c : Frame A B h p)
    (cross : Crossing A B h) : ∃ s q, Bands A B h p s q := by
  let d := 2*h+1
  let U := cut A (· ≤ d)
  let s := U.natDegree
  let q := d-s
  have sd : s ≤ d := prefix_deg A d
  have sq : s+q=2*h+1 := by dsimp [q,d] at *; omega
  have az : A.coeff s ≠ 0 := prefix_top A d c.a0
  have maxA (i : ℕ) (ai : A.coeff i ≠ 0) (id : i ≤ d) : i ≤ s := by
    apply le_natDegree_of_ne_zero (p := U)
    simpa [U,id] using ai
  obtain ⟨u,un,ud,ub⟩ := cross
  have us := maxA u un ud
  have db := c.db
  have budget : p+q ≤ h+1 := by omega
  have pos : 0 < p+q := by
    by_contra! neg
    have ex := unit_pair_unique A B c.ha c.hb c.bf 0 B.natDegree s 0 c.a0 c.bt az
      (c.b0 ▸ one_ne_zero) (by omega)
    omega
  refine ⟨s,q,sq,budget,pos,az,?_,?_⟩
  · intro i ai
    have z := c.incl i 0 ai (c.b0 ▸ one_ne_zero)
    have t := c.incl i B.natDegree ai (c.bt ▸ one_ne_zero)
    by_cases id : i ≤ d
    · have mx := maxA i ai id
      omega
    · dsimp [d] at id
      omega
  · intro j bj
    have := c.incl s j az bj
    omega

end Green28R03
