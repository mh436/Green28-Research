import ProofEither

noncomputable section
open Polynomial Finset Green28 Green28R03

namespace Green28R04

/-- All possibly nonzero pairs at this particular index survive the two cuts. -/
theorem retained_coefficient (A B : Poly) (I J : ℕ → Prop) (n : ℕ)
    (all : ∀ i j, i+j=n → A.coeff i≠0 → B.coeff j≠0 → I i ∧ J j) :
    (A*B).coeff n = (cut A I*cut B J).coeff n := by
  classical
  rw [coeff_mul, coeff_mul]
  apply Finset.sum_congr rfl
  rintro ⟨i,j⟩ mem
  by_cases ai : A.coeff i=0
  · by_cases keep : I i <;> simp [keep,ai]
  by_cases bj : B.coeff j=0
  · by_cases keep : J j <;> simp [keep,bj]
  obtain ⟨a,b⟩ := all i j (Finset.mem_antidiagonal.mp mem) ai bj
  simp [a,b]

theorem clipped_coefficient_le (A B : Poly) (I J : ℕ → Prop) (ha : Nonneg A)
    (hb : Nonneg B) (n : ℕ) : (cut A I * cut B J).coeff n ≤ (A*B).coeff n := by
  classical
  rw [coeff_mul,coeff_mul]
  apply Finset.sum_le_sum
  rintro ⟨i,j⟩ _
  by_cases ai : I i <;> by_cases bj : J j <;> simp [ai,bj,mul_nonneg (ha i) (hb j)]

theorem shifted_piece_coeff (A B : Poly) (l q m : ℕ) :
    (cut A (l≤·) * cut B (·≤q)).coeff (l+m) = (down A l*cut B (·≤q)).coeff m := by
  rw [← raise_down,mul_assoc,coeff_X_pow_mul',if_pos (by omega : l≤l+m)]
  simp

theorem suffix_degree_monic (F : Poly) (mf : F.Monic) (t : ℕ) (td : t≤F.natDegree) :
    (down F t).natDegree=F.natDegree-t ∧ (down F t).Monic := by
  have atTop : (down F t).coeff (F.natDegree-t)=1 := by
    simpa only [coeff_down,Nat.sub_add_cancel td] using mf.coeff_natDegree
  have deg : (down F t).natDegree=F.natDegree-t := by
    apply natDegree_eq_of_le_of_coeff_ne_zero _ (atTop ▸ one_ne_zero)
    apply natDegree_le_iff_coeff_eq_zero.mpr
    intro n hn
    rw [coeff_down]
    exact coeff_eq_zero_of_natDegree_lt (by omega)
  refine ⟨deg,?_⟩
  show (down F t).coeff (down F t).natDegree=1
  rwa [deg]

/-- The whole shifted product when an upper rectangle is isolated. -/
theorem down_rectangle (A B : Poly) (l u : ℕ) (pairs : ∀ i j, A.coeff i≠0 → B.coeff j≠0 →
    (l+u≤i+j ↔ l≤i ∧ u≤j)) : down (A*B) (l+u)=down A l*down B u := by
  apply (Polynomial.isRegular_X_pow (R := ℝ) (l+u)).1
  calc
    X^(l+u) * down (A*B) (l+u) = cut (A*B) (l+u ≤ ·) := raise_down _ _
    _ = cut A (l ≤ ·) * cut B (u ≤ ·) := cut_mul _ _ _ _ _ pairs
    _ = X^(l+u) * (down A l * down B u) := by
      rw [← raise_down,← raise_down,pow_add]; ac_rfl

structure LayerFrame (A B : Poly) (h p : ℕ) : Prop where
  ma : A.Monic
  mb : B.Monic
  ha : Nonneg A
  hb : Nonneg B
  bf : Binary (A*B)
  a0 : A.coeff 0 = 1
  b0 : B.coeff 0 = 1
  da : A.natDegree = 3*h+2+p
  db : B.natDegree+p = 2*h+2
  gap : ∀ n, (A*B).coeff n ≠ 0 → n ≤ 2*h+2 ∨ 3*h+2 ≤ n

def LayerCrossing (A B : Poly) (h : ℕ) : Prop :=
  ∃ i, A.coeff i ≠ 0 ∧ i ≤ 2*h+2 ∧ 3*h+2 ≤ i+B.natDegree

namespace LayerFrame
variable {A B : Poly} {h p : ℕ} (c : LayerFrame A B h p)
include c

theorem ua : ∀ i, A.coeff i ≤ 1 := coeff_bound A B c.mb c.ha c.hb c.bf
theorem ub : ∀ i, B.coeff i ≤ 1 := coeff_bound B A c.ma c.hb c.ha (by
  rw [mul_comm B A]; exact c.bf)
theorem atM : A.coeff (3*h+2+p) = 1 := c.da ▸ c.ma.coeff_natDegree
theorem bt : B.coeff B.natDegree = 1 := c.mb.coeff_natDegree
theorem df : (A*B).natDegree = 5*h+4 := by
  rw [c.ma.natDegree_mul c.mb,c.da]
  have := c.db
  omega
theorem incl (i j : ℕ) (ai : A.coeff i ≠ 0) (bj : B.coeff j ≠ 0) :
    i+j ≤ 2*h+2 ∨ 3*h+2 ≤ i+j := c.gap (i+j) (nonzero_sum A B c.ha c.hb ai bj)

theorem closed (off : ¬ LayerCrossing A B h) (low : Fair (cut (A*B) (· ≤ 2*h+2))) :
    Binary B := by
  let d := 2*h+2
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

end LayerFrame

structure LayerBands (A B : Poly) (h p s q : ℕ) : Prop where
  sq : s+q = 2*h+2
  budget : p+q ≤ h+2
  pos : 0 < p+q
  aS : A.coeff s ≠ 0
  aBand : ∀ i, A.coeff i ≠ 0 → i ≤ p ∨ (h+p ≤ i ∧ i ≤ s) ∨ 3*h+2 ≤ i
  bBand : ∀ j, B.coeff j ≠ 0 → j ≤ q ∨ h+q ≤ j

theorem LayerFrame.bands {A B : Poly} {h p : ℕ} (c : LayerFrame A B h p)
    (cross : LayerCrossing A B h) : ∃ s q, LayerBands A B h p s q := by
  let d := 2*h+2
  let U := cut A (· ≤ d)
  let s := U.natDegree
  let q := d-s
  have sd : s ≤ d := prefix_deg A d
  have sq : s+q=2*h+2 := by dsimp [q,d] at *; omega
  have az : A.coeff s ≠ 0 := prefix_top A d c.a0
  have maxA (i : ℕ) (ai : A.coeff i ≠ 0) (id : i ≤ d) : i ≤ s := by
    apply le_natDegree_of_ne_zero (p := U)
    simpa [U,id] using ai
  obtain ⟨u,un,ud,ub⟩ := cross
  have us := maxA u un ud
  have db := c.db
  have budget : p+q ≤ h+2 := by omega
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


variable {A B : Poly} {h p : ℕ}

theorem LayerFrame.reflected (c : LayerFrame A B h p) : LayerFrame A.reverse B.reverse h p := by
  have revA : A.reverse.natDegree=A.natDegree := degree_reflect_unit A _ le_rfl c.a0
  have revB : B.reverse.natDegree=B.natDegree := degree_reflect_unit B _ le_rfl c.b0
  have idprod := (reverse_mul_of_domain A B).symm
  refine ⟨monic_reflect_unit A _ le_rfl c.a0,monic_reflect_unit B _ le_rfl c.b0,
    (fun n => (coeff_reverse A n).symm ▸ c.ha _),(fun n => (coeff_reverse B n).symm ▸ c.hb _),
    ?_,?_,?_,revA.trans c.da,?_,?_⟩
  · rw [idprod]
    exact (bit_reflect _ _).2 c.bf
  · simpa only [coeff_zero_reverse] using c.ma
  · simpa only [coeff_zero_reverse] using c.mb
  · rw [revB]
    exact c.db
  · intro n nz
    rw [idprod] at nz
    have lim := (le_natDegree_of_ne_zero nz).trans (A*B).reverse_natDegree_le
    rw [coeff_reverse,revAt_le lim] at nz
    have gap := c.gap _ nz
    have df := c.df
    omega

theorem LayerFrame.reflected_crossing (c : LayerFrame A B h p) (cross : LayerCrossing A B h) :
    LayerCrossing A.reverse B.reverse h := by
  obtain ⟨i,ai,id,ib⟩ := cross
  have da := c.da
  have db := c.db
  have im := le_natDegree_of_ne_zero ai
  have revB : B.reverse.natDegree=B.natDegree := degree_reflect_unit B _ le_rfl c.b0
  refine ⟨A.natDegree-i,?_,by omega,by omega⟩
  rwa [coeff_reverse,revAt_le (by omega),show A.natDegree-(A.natDegree-i)=i by omega]

theorem LayerFrame.reflected_prefix_fair (c : LayerFrame A B h p) (hi : Fair (down (A*B) (4*h+2))) :
    Fair (cut (A.reverse*B.reverse) (· ≤ h+2)) := by
  rw [← reverse_mul_of_domain]
  have df := c.df
  apply fair_from_reflected (cut (A*B).reverse (· ≤ h+2)) (h+2)
    (cut_bin _ _ ((bit_reflect _ _).2 c.bf))
  · simpa only [coeff_cut,if_pos (Nat.zero_le _),coeff_zero_reverse] using c.ma.mul c.mb
  · exact prefix_deg _ _
  · rw [reflect_prefix_reverse (A*B) (h+2) (by omega),show (A*B).natDegree-(h+2)=4*h+2 by omega]
    exact hi


end Green28R04
