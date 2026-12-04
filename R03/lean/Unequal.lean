import ProofBase

noncomputable section
open Polynomial Green28

namespace Green28R03

private theorem whole_prefix (A : Poly) : cut A (· ≤ A.natDegree) = A := by
  ext n
  by_cases hn : n ≤ A.natDegree
  · simp [hn]
  · simp [hn, coeff_eq_zero_of_natDegree_lt (p := A) (by omega : A.natDegree < n)]

private theorem monic_down {A : Poly} (ma : A.Monic) (u : ℕ) (hu : u ≤ A.natDegree) :
    (down A u).Monic := by
  have at_top : (down A u).coeff (A.natDegree-u)=1 := by
    simpa [Nat.sub_add_cancel hu] using ma.coeff_natDegree
  have deg : (down A u).natDegree = A.natDegree-u := by
    apply le_antisymm
    · apply natDegree_le_iff_coeff_eq_zero.mpr
      intro i hi
      rw [coeff_down]
      apply coeff_eq_zero_of_natDegree_lt
      omega
    · exact le_natDegree_of_ne_zero (at_top ▸ one_ne_zero)
  show (down A u).coeff (down A u).natDegree=1
  rwa [deg]

/-- The two windows generally have different widths. The upper cutoff is independent
    of the upper block degree, while its resulting window length depends on that degree. -/
theorem unequal_positions (v w L b s M i j : ℕ)
    (strict_low : 3*v < 2*L) (strict_high : 2*v+w < 2*L)
    (deg : M+b=L+w) (small : b≤v) (sv : s≤v) (cross : L≤s+b)
    (im : i≤M) (jb : j≤b) (side : i≤s ∨ L≤i)
    (ib : i+b≤v ∨ L≤i+b) (sj : s+j≤v ∨ L≤s+j) :
    (i+j≤2*v-L ↔ i≤v-b ∧ j≤v-s) ∧
    (L+(L-v)≤i+j ↔ L≤i ∧ L-v≤j) := by
  constructor <;> constructor
  · intro hyp
    constructor <;> omega
  · rintro ⟨hi,hj⟩
    omega
  · intro hyp
    constructor <;> omega
  · rintro ⟨hi,hj⟩
    omega

private theorem unequal_oriented (A B : Poly) (v w L : ℕ)
    (strict_low : 3*v<2*L) (strict_high : 2*v+w<2*L)
    (degrees : A.natDegree+B.natDegree=L+w) (large : L≤A.natDegree) (small : B.natDegree≤v)
    (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B)
    (bf : Binary (A*B)) (u : (A*B).coeff 0=1)
    (band : ∀ n, (A*B).coeff n≠0 → n≤v ∨ L≤n)
    (low : Fair (cut (A*B) (· ≤ v))) (front : Fair (cut (A*B) (· ≤ 2*v-L)))
    (back : Fair (down (A*B) (L+(L-v)))) : Binary A ∧ Binary B := by
  have ua := coeff_bound A B mb ha hb bf
  have ub := coeff_bound B A ma hb ha (by rwa [mul_comm B A])
  rw [mul_coeff_zero] at u
  obtain ⟨a0,b0⟩ := one_pair (ha 0) (hb 0) (ua 0) (ub 0) u
  let b := B.natDegree
  let s := (cut A (· ≤ v)).natDegree
  have sv : s≤v := prefix_deg A v
  have as_ : A.coeff s≠0 := prefix_top A v a0
  have bt : B.coeff b≠0 := mb.coeff_natDegree ▸ one_ne_zero
  have upto (i : ℕ) (ai : A.coeff i≠0) (iv : i≤v) : i≤s := by
    apply le_natDegree_of_ne_zero (p := cut A (· ≤ v))
    simpa [iv] using ai
  have bb : Binary B := by
    by_cases closed : s+b<L
    · have e := cut_mul A B (· ≤ v) (· ≤ v) (· ≤ b) (by
        intro i j ai bj
        have ij := band (i+j) (nonzero_sum _ _ ha hb ai bj)
        have jb : j≤b := le_natDegree_of_ne_zero bj
        constructor
        · intro h
          exact ⟨by omega,jb⟩
        · rintro ⟨iv,_⟩
          have := upto i ai iv
          omega)
      have bin : Binary (cut A (· ≤ v) * cut B (· ≤ b)) := e ▸ cut_bin _ _ bf
      have mons := monic_prefix_factors A B v b ha hb a0 b0 ua ub bin
      have allB : cut B (· ≤ b)=B := whole_prefix B
      rw [allB] at e
      exact (low _ B mons.1 mb (cut_nn _ _ ha) hb e.symm).2
    · have cross : L≤s+b := by omega
      have pairs (i j : ℕ) (ai : A.coeff i≠0) (bj : B.coeff j≠0) :
          (i+j≤2*v-L ↔ i≤v-b ∧ j≤v-s) ∧
          (L+(L-v)≤i+j ↔ L≤i ∧ L-v≤j) := by
        have ig := band (i+0) (nonzero_sum _ _ ha hb ai (b0 ▸ one_ne_zero))
        have side : i≤s ∨ L≤i := ig.imp (fun h => upto i ai (by omega)) (by omega)
        exact unequal_positions v w L b s A.natDegree i j strict_low strict_high degrees small sv
          cross (le_natDegree_of_ne_zero ai) (le_natDegree_of_ne_zero bj) side
          (band _ (nonzero_sum _ _ ha hb ai bt)) (band _ (nonzero_sum _ _ ha hb as_ bj))
      have bottom_eq := cut_mul A B (· ≤ 2*v-L) (· ≤ v-b) (· ≤ v-s)
        (fun i j ai bj => (pairs i j ai bj).1)
      have top_eq := cut_mul A B (L+(L-v) ≤ ·) (L ≤ ·) (L-v ≤ ·)
        (fun i j ai bj => (pairs i j ai bj).2)
      have shifted : down (A*B) (L+(L-v))=down A L*down B (L-v) := by
        apply (Polynomial.isRegular_X_pow (R := ℝ) (L+(L-v))).1
        calc
          X^(L+(L-v)) * down (A*B) (L+(L-v)) = cut (A*B) (L+(L-v) ≤ ·) := raise_down _ _
          _ = cut A (L ≤ ·) * cut B (L-v ≤ ·) := top_eq
          _ = X^(L+(L-v)) * (down A L*down B (L-v)) := by
            rw [← raise_down,← raise_down,pow_add]; ac_rfl
      have bin := bottom_eq ▸ cut_bin (A*B) (· ≤ 2*v-L) bf
      have mons := monic_prefix_factors A B (v-b) (v-s) ha hb a0 b0 ua ub bin
      have lo := (front _ _ mons.1 mons.2 (cut_nn _ _ ha) (cut_nn _ _ hb) bottom_eq.symm).2
      have bmin : L-v≤B.natDegree := by change L-v≤b; omega
      have hi := (back _ _ (monic_down ma L large) (monic_down mb _ bmin)
        (fun n => (coeff_down _ _ n).symm ▸ ha _) (fun n => (coeff_down _ _ n).symm ▸ hb _)
        shifted.symm).2
      intro j
      by_cases jq : j≤v-s
      · simpa [jq] using lo j
      by_cases zero : B.coeff j=0
      · exact Or.inl zero
      have sg := band (s+j) (nonzero_sum _ _ ha hb as_ zero)
      have cut_j : L-v≤j := by omega
      simpa [Nat.sub_add_cancel cut_j] using hi (j-(L-v))
  exact ⟨binary_cofactor A B mb bb ha hb bf,bb⟩

/-- An intrinsic two-window criterion, allowing different lower and upper degrees. -/
theorem unequal_intrinsic (F : Poly) (v w L : ℕ) (above : 2*v<L+w) (upper : w<L)
    (strict_low : 3*v<2*L) (strict_high : 2*v+w<2*L)
    (bf : Binary F) (f0 : F.coeff 0=1) (df : F.natDegree=L+w)
    (band : ∀ n, F.coeff n≠0 → n≤v ∨ L≤n)
    (low : Fair (cut F (· ≤ v))) (front : Fair (cut F (· ≤ 2*v-L)))
    (back : Fair (down F (L+(L-v)))) : Fair F := by
  intro A B ma mb ha hb eq
  subst F
  have degrees := (ma.natDegree_mul mb).symm.trans df
  have unit : A.coeff 0*B.coeff 0=1 := by simpa only [mul_coeff_zero] using f0
  have z : A.coeff 0*B.coeff 0≠0 := by rw [unit]; exact one_ne_zero
  have az := left_ne_zero_of_mul z
  have bz := right_ne_zero_of_mul z
  have aBand : A.natDegree≤v ∨ L≤A.natDegree := by
    simpa using band (A.natDegree+0)
      (nonzero_sum A B ha hb (ma.coeff_natDegree ▸ one_ne_zero) bz)
  have bBand : B.natDegree≤v ∨ L≤B.natDegree := by
    simpa using band (0+B.natDegree)
      (nonzero_sum A B ha hb az (mb.coeff_natDegree ▸ one_ne_zero))
  by_cases la : L≤A.natDegree
  · exact unequal_oriented A B v w L strict_low strict_high degrees la (by omega)
      ma mb ha hb bf f0 band low front back
  · rw [mul_comm A B] at bf f0 band low front back
    exact (unequal_oriented B A v w L strict_low strict_high (by omega) (by omega) (by omega)
      mb ma hb ha bf f0 band low front back).symm

/-- Data of any separated pair of binary blocks, before imposing a fairness input. -/
theorem separated_data (V W : Poly) (v w L : ℕ) (sep : v<L)
    (dv : V.natDegree=v) (dw : W.natDegree=w) (bv : Binary V) (bw : Binary W)
    (v0 : V.coeff 0=1) (w0 : W.coeff 0=1) :
    let F := V+X^L*W
    Binary F ∧ F.coeff 0=1 ∧ F.natDegree=L+w ∧
      (∀ n,F.coeff n≠0 → n≤v ∨ L≤n) ∧ cut F (· ≤ v)=V := by
  let F := V+X^L*W
  have below (n : ℕ) (h : n<L) : F.coeff n=V.coeff n := by
    simp [F,coeff_X_pow_mul',Nat.not_le.mpr h]
  have after (n : ℕ) (h : L≤n) : F.coeff n=W.coeff (n-L) := by
    have vz : V.coeff n=0 := coeff_eq_zero_of_natDegree_lt (by omega)
    simp [F,coeff_X_pow_mul',h,vz]
  have nonzero : W≠0 := by intro h; simp [h] at w0
  have last : F.coeff (L+w)≠0 := by
    rw [after _ (by omega),Nat.add_sub_cancel_left,← dw,coeff_natDegree]
    exact leadingCoeff_ne_zero.mpr nonzero
  have degree : F.natDegree=L+w := by
    apply natDegree_eq_of_le_of_coeff_ne_zero _ last
    apply natDegree_le_iff_coeff_eq_zero.mpr
    intro n hn
    rw [after _ (by omega)]
    apply coeff_eq_zero_of_natDegree_lt
    omega
  refine ⟨?_,(below 0 (by omega)).trans v0,degree,?_,?_⟩
  · intro n
    by_cases h : n<L
    · rw [below n h]; exact bv n
    · rw [after n (by omega)]; exact bw _
  · intro n nz
    by_cases h : L≤n
    · exact Or.inr h
    · rw [below n (by omega)] at nz
      have := le_natDegree_of_ne_zero nz
      omega
  · ext n
    by_cases h : n≤v
    · simp [h,below n (by omega)]
    · simp [h,coeff_eq_zero_of_natDegree_lt (p:=V) (by omega : V.natDegree<n)]

/-- The two shift inequalities are equivalent to v + max v w ≤ L + K. -/
theorem unequal_transfer (V W : Poly) (v w L K : ℕ) (base : Green28R02.FairThrough K)
    (large : 2*K<v) (upper_large : K<w) (left : 2*v≤L+K) (right : v+w≤L+K)
    (dv : V.natDegree=v) (dw : W.natDegree=w) (bv : Binary V) (bw : Binary W)
    (v0 : V.coeff 0=1) (w0 : W.coeff 0=1) (fv : Fair V) : Fair (V+X^L*W) := by
  let F := V+X^L*W
  obtain ⟨bF,uF,dF,gap,cutV⟩ := separated_data V W v w L (by omega) dv dw bv bw v0 w0
  apply unequal_intrinsic F v w L (by omega) (by omega) (by omega) (by omega) bF uF dF gap
  · exact cutV.symm ▸ fv
  · exact base _ (cut_bin F _ bF) ((prefix_deg _ _).trans (by omega))
  · apply base _ (fun n => (coeff_down _ _ n).symm ▸ bF _)
    apply natDegree_le_iff_coeff_eq_zero.mpr
    intro n hn
    rw [coeff_down]
    apply coeff_eq_zero_of_natDegree_lt
    change (V+X^L*W).natDegree < n+(L+(L-v))
    omega

/-- Iterating the unequal-degree transfer requires only an initially fair lower block. -/
theorem successive_blocks (K : ℕ) (base : Green28R02.FairThrough K)
    (F W : ℕ → Poly) (L : ℕ → ℕ) (initial : Fair (F 0)) (b0 : Binary (F 0))
    (u0 : (F 0).coeff 0=1) (bw : ∀ i, Binary (W i)) (uw : ∀ i, (W i).coeff 0=1)
    (step : ∀ i, F (i+1)=F i+X^(L i)*W i)
    (lo : ∀ i, 2*K<(F i).natDegree) (hi : ∀ i, K<(W i).natDegree)
    (gap1 : ∀ i, 2*(F i).natDegree≤L i+K)
    (gap2 : ∀ i, (F i).natDegree+(W i).natDegree≤L i+K) :
    ∀ i, Binary (F i) ∧ (F i).coeff 0=1 ∧ Fair (F i) := by
  intro i
  induction i with
  | zero => exact ⟨b0,u0,initial⟩
  | succ i prev =>
    obtain ⟨bi,ui,fi⟩ := prev
    have low_i := lo i
    have shift_i := gap1 i
    have data := separated_data (F i) (W i) _ _ (L i) (by omega) rfl rfl bi (bw i) ui (uw i)
    rw [step i]
    exact ⟨data.1,data.2.1,unequal_transfer _ _ _ _ _ K base low_i (hi i)
      shift_i (gap2 i) rfl rfl bi (bw i) ui (uw i) fi⟩

end Green28R03
