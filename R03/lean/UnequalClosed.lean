import Unequal

noncomputable section
open Polynomial Green28

namespace Green28R03

/-- The only potential extra pairs when one or both separation inequalities is an equality. -/
theorem unequal_boundary_pairs (v w L b s M p q i j : ℕ) (sep : v<L)
    (leftBound : 3*v≤2*L) (rightBound : 2*v+w≤2*L)
    (bp : b+p=v) (sq : s+q=v) (deg : M+b=L+w) (cross : L≤s+b)
    (im : i≤M) (jb : j≤b) (side : i≤s ∨ L≤i)
    (left : i≤p ∨ L-v+p≤i) (right : j≤q ∨ L-v+q≤j) :
    ((i+j≤2*v-L ∧ ¬(i≤p ∧ j≤q)) →
      3*v=2*L ∧ ((p=0 ∧ i=L-v ∧ j=0) ∨ (q=0 ∧ i=0 ∧ j=L-v))) ∧
    ((L+(L-v)≤i+j ∧ ¬(L≤i ∧ L-v≤j)) →
      (3*v=2*L ∧ p+q=0 ∧ i=s ∧ j=b) ∨
      (2*v+w=2*L ∧ p+q=2*v-L ∧ i=M ∧ j=q)) := by
  rcases side with a|a <;> rcases left with l|l <;> rcases right with r|r <;>
    constructor <;> intro e <;> omega

private theorem suffix_monic (F : Poly) (mf : F.Monic) (t : ℕ) (td : t≤F.natDegree) :
    (down F t).Monic := by
  have atTop : (down F t).coeff (F.natDegree-t)=1 := by
    simpa only [coeff_down,Nat.sub_add_cancel td] using mf.coeff_natDegree
  have deg : (down F t).natDegree=F.natDegree-t := by
    apply natDegree_eq_of_le_of_coeff_ne_zero _ (atTop ▸ one_ne_zero)
    apply natDegree_le_iff_coeff_eq_zero.mpr
    intro n hn
    rw [coeff_down]
    exact coeff_eq_zero_of_natDegree_lt (by omega)
  show (down F t).coeff (down F t).natDegree=1
  rwa [deg]

private theorem orientation (A B : Poly) (v w L : ℕ) (sep : v<L)
    (leftBound : 3*v≤2*L) (rightBound : 2*v+w≤2*L)
    (deg : A.natDegree+B.natDegree=L+w) (large : L≤A.natDegree) (small : B.natDegree≤v)
    (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B)
    (bf : Binary (A*B)) (unit : (A*B).coeff 0=1)
    (gap : ∀ n, (A*B).coeff n≠0 → n≤v ∨ L≤n)
    (low : Fair (cut (A*B) (· ≤ v))) (front : Fair (cut (A*B) (· ≤ 2*v-L)))
    (back : Fair (down (A*B) (L+(L-v)))) : Binary A ∧ Binary B := by
  have ua := coeff_bound A B mb ha hb bf
  have ub := coeff_bound B A ma hb ha (by rwa [mul_comm B A])
  rw [mul_coeff_zero] at unit
  obtain ⟨a0,b0⟩ := one_pair (ha 0) (hb 0) (ua 0) (ub 0) unit
  let b := B.natDegree
  let s := (cut A (· ≤ v)).natDegree
  let p := v-b
  let q := v-s
  have sv : s≤v := prefix_deg A v
  have as_ : A.coeff s≠0 := prefix_top A v a0
  have bt : B.coeff b=1 := mb.coeff_natDegree
  have bp : b+p=v := by dsimp [b,p]; omega
  have sq : s+q=v := by dsimp [q]; omega
  have supportSum (i j : ℕ) (ai : A.coeff i≠0) (bj : B.coeff j≠0) :=
    gap (i+j) (nonzero_sum _ _ ha hb ai bj)
  have maxA (i : ℕ) (ai : A.coeff i≠0) (iv : i≤v) : i≤s := by
    apply le_natDegree_of_ne_zero (p := cut A (· ≤ v))
    simpa [iv] using ai
  have bb : Binary B := by
    by_cases closed : s+b<L
    · have eq := cut_mul A B (· ≤ v) (· ≤ v) (· ≤ b) (by
        intro i j ai bj
        have gj := supportSum i j ai bj
        have jb : j≤b := le_natDegree_of_ne_zero bj
        constructor
        · intro sum; exact ⟨by omega,jb⟩
        · rintro ⟨iv,_⟩
          have := maxA i ai iv
          omega)
      have bin := eq ▸ cut_bin (A*B) (· ≤ v) bf
      have mons := monic_prefix_factors A B v b ha hb a0 b0 ua ub bin
      have whole : cut B (· ≤ b)=B := by
        ext i
        by_cases ib : i≤b
        · simp [ib]
        · simp [ib,coeff_eq_zero_of_natDegree_lt (p := B) (by omega : B.natDegree<i)]
      rw [whole] at eq
      exact (low _ B mons.1 mb (cut_nn _ _ ha) hb eq.symm).2
    · have cross : L≤s+b := by omega
      have budget : p+q≤2*v-L := by omega
      have pos : 0<p+q := by
        by_contra! bad
        have collision := unit_pair_unique A B ha hb bf 0 b s 0 a0 bt as_
          (b0 ▸ one_ne_zero) (by omega)
        omega
      have limits (i j : ℕ) (ai : A.coeff i≠0) (bj : B.coeff j≠0) :
          (i≤s ∨ L≤i) ∧ (i≤p ∨ L-v+p≤i) ∧ (j≤q ∨ L-v+q≤j) := by
        have const := supportSum i 0 ai (b0 ▸ one_ne_zero)
        have top := supportSum i b ai (bt ▸ one_ne_zero)
        have sj := supportSum s j as_ bj
        have sd : i≤s ∨ L≤i := by
          rcases const with a|a
          · exact Or.inl (maxA i ai (by omega))
          · exact Or.inr (by omega)
        omega
      have extra (i j : ℕ) (ai : A.coeff i≠0) (bj : B.coeff j≠0) := by
        have ab := limits i j ai bj
        exact unequal_boundary_pairs v w L b s A.natDegree p q i j sep leftBound rightBound bp sq
          (by omega) cross (le_natDegree_of_ne_zero ai) (le_natDegree_of_ne_zero bj) ab.1 ab.2.1 ab.2.2
      have lowB : Binary (cut B (· ≤ q)) := by
        by_cases qz : q=0
        · intro i
          by_cases iz : i=0 <;> simp [qz,iz,b0]
        · have eq : cut (A*B) (· ≤ 2*v-L)=cut A (· ≤ p)*cut B (· ≤ q) := by
            apply cut_mul
            intro i j ai bj
            constructor
            · intro ij
              by_contra bad
              have ed := (extra i j ai bj).1 ⟨ij,bad⟩
              rcases ed with ⟨boundary,⟨pz,i0,_⟩|⟨zero,_⟩⟩
              · have collision := unit_pair_unique A B ha hb bf A.natDegree 0 i b ma.coeff_natDegree
                  b0 ai (bt ▸ one_ne_zero) (by omega)
                omega
              · exact qz zero
            · rintro ⟨ip,jq⟩
              omega
          have bin := eq ▸ cut_bin (A*B) (· ≤ 2*v-L) bf
          have mons := monic_prefix_factors A B p q ha hb a0 b0 ua ub bin
          exact (front _ _ mons.1 mons.2 (cut_nn _ _ ha) (cut_nn _ _ hb) eq.symm).2
      intro j
      by_cases jq : j≤q
      · simpa only [coeff_cut,if_pos jq] using lowB j
      by_cases zero : B.coeff j=0
      · exact Or.inl zero
      have jB := le_natDegree_of_ne_zero zero
      have jHi := (limits 0 j (a0 ▸ one_ne_zero) zero).2.2
      by_cases full : p+q=2*v-L
      · exact Or.inr ((show j=b by omega) ▸ bt)
      · have top := cut_mul A B (L+(L-v) ≤ ·) (L ≤ ·) (L-v ≤ ·) (by
          intro i' j' ai bj
          constructor
          · intro sum
            by_contra bad
            rcases (extra i' j' ai bj).2 ⟨sum,bad⟩ with e|e <;> omega
          · rintro ⟨a,b'⟩
            omega)
        have shifted : down (A*B) (L+(L-v))=down A L*down B (L-v) := by
          apply (Polynomial.isRegular_X_pow (R := ℝ) (L+(L-v))).1
          calc
            X^(L+(L-v)) * down (A*B) (L+(L-v)) = cut (A*B) (L+(L-v) ≤ ·) := raise_down _ _
            _ = cut A (L ≤ ·) * cut B (L-v ≤ ·) := top
            _ = X^(L+(L-v)) * (down A L * down B (L-v)) := by
              rw [← raise_down,← raise_down,pow_add]; ac_rfl
        have bmin : L-v≤B.natDegree := by omega
        have highB := (back _ _ (suffix_monic A ma L large) (suffix_monic B mb _ bmin)
          (fun n => (coeff_down A L n).symm ▸ ha _) (fun n => (coeff_down B (L-v) n).symm ▸ hb _)
          shifted.symm).2
        simpa only [coeff_down,Nat.sub_add_cancel (by omega : L-v≤j)] using highB (j-(L-v))
  exact ⟨binary_cofactor _ _ mb bb ha hb bf,bb⟩

/-- Both window bounds and the two degree-orientation inequalities may be weak when
    the product has a separated cut. Two equal positive factor degrees would collide. -/
theorem unequal_intrinsic_weak (F : Poly) (v w L : ℕ) (sep : v<L) (above : 2*v≤L+w) (upper : w≤L)
    (leftBound : 3*v≤2*L) (rightBound : 2*v+w≤2*L)
    (bf : Binary F) (unit : F.coeff 0=1) (degree : F.natDegree=L+w)
    (gap : ∀ n, F.coeff n≠0 → n≤v ∨ L≤n)
    (low : Fair (cut F (· ≤ v))) (front : Fair (cut F (· ≤ 2*v-L)))
    (back : Fair (down F (L+(L-v)))) : Fair F := by
  intro A B ma mb ha hb eq
  subst F
  have degs := (ma.natDegree_mul mb).symm.trans degree
  have c0 : A.coeff 0*B.coeff 0=1 := by simpa only [mul_coeff_zero] using unit
  obtain ⟨a0,b0⟩ := one_pair (ha 0) (hb 0) (coeff_bound A B mb ha hb bf 0)
    (coeff_bound B A ma hb ha (by rwa [mul_comm B A]) 0) c0
  have az : A.coeff A.natDegree≠0 := ma.coeff_natDegree ▸ one_ne_zero
  have bz : B.coeff B.natDegree≠0 := mb.coeff_natDegree ▸ one_ne_zero
  have diff : A.natDegree ≠ B.natDegree := by
    intro same
    have ex := unit_pair_unique A B ha hb bf A.natDegree 0 0 B.natDegree ma.coeff_natDegree
      b0 (a0 ▸ one_ne_zero) bz (by omega)
    omega
  have aBand := gap _ (nonzero_sum A B ha hb az (b0 ▸ one_ne_zero))
  have bBand := gap _ (nonzero_sum A B ha hb (a0 ▸ one_ne_zero) bz)
  by_cases large : L≤A.natDegree
  · exact orientation A B v w L sep leftBound rightBound degs large (by omega)
      ma mb ha hb bf unit gap low front back
  · rw [mul_comm A B] at bf unit gap low front back
    exact (orientation B A v w L sep leftBound rightBound (by omega) (by omega) (by omega)
      mb ma hb ha bf unit gap low front back).symm

/-- The strict orientation assumptions imply separation. Both local window
    boundaries are included for arbitrary nonnegative real monic decompositions. -/
theorem unequal_intrinsic_closed (F : Poly) (v w L : ℕ) (above : 2*v<L+w) (upper : w<L)
    (leftBound : 3*v≤2*L) (rightBound : 2*v+w≤2*L)
    (bf : Binary F) (unit : F.coeff 0=1) (degree : F.natDegree=L+w)
    (gap : ∀ n, F.coeff n≠0 → n≤v ∨ L≤n)
    (low : Fair (cut F (· ≤ v))) (front : Fair (cut F (· ≤ 2*v-L)))
    (back : Fair (down F (L+(L-v)))) : Fair F :=
  unequal_intrinsic_weak F v w L (by omega) above.le upper.le leftBound rightBound bf unit degree
    gap low front back

/-- Finite fairness transfers with both block-size thresholds closed. Positive
    lower block degree guarantees the gap even when K=0. -/
theorem unequal_transfer_closed (V W : Poly) (v w L K : ℕ) (base : Green28R02.FairThrough K)
    (positive : 0<v) (large : 2*K≤v) (upperLarge : K≤w)
    (left : 2*v≤L+K) (right : v+w≤L+K)
    (dv : V.natDegree=v) (dw : W.natDegree=w) (bv : Binary V) (bw : Binary W)
    (v0 : V.coeff 0=1) (w0 : W.coeff 0=1) (fv : Fair V) : Fair (V+X^L*W) := by
  let F := V+X^L*W
  obtain ⟨binary,unit,degree,gap,cutV⟩ := separated_data V W v w L (by omega) dv dw bv bw v0 w0
  apply unequal_intrinsic_weak F v w L (by omega) (by omega) (by omega) (by omega) (by omega)
    binary unit degree gap (cutV.symm ▸ fv)
  · exact base _ (cut_bin _ _ binary) ((prefix_deg _ _).trans (by omega))
  · apply base _ (fun n => (coeff_down _ _ n).symm ▸ binary _)
    apply natDegree_le_iff_coeff_eq_zero.mpr
    intro n hn
    rw [coeff_down]
    apply coeff_eq_zero_of_natDegree_lt
    change (V+X^L*W).natDegree < n+(L+(L-v))
    omega

/-- Successive separated blocks satisfy the weak size and shift bounds. Positive
    degree is required only at the start and is then inherited by induction. -/
theorem successive_blocks_closed (K : ℕ) (base : Green28R02.FairThrough K)
    (F W : ℕ → Poly) (L : ℕ → ℕ) (initial : Fair (F 0)) (b0 : Binary (F 0))
    (u0 : (F 0).coeff 0=1) (positive : 0<(F 0).natDegree)
    (bw : ∀ i, Binary (W i)) (uw : ∀ i, (W i).coeff 0=1)
    (step : ∀ i, F (i+1)=F i+X^(L i)*W i)
    (large : ∀ i, 2*K≤(F i).natDegree) (upperLarge : ∀ i, K≤(W i).natDegree)
    (left : ∀ i, 2*(F i).natDegree≤L i+K)
    (right : ∀ i, (F i).natDegree+(W i).natDegree≤L i+K) :
    ∀ i, Binary (F i) ∧ (F i).coeff 0=1 ∧ Fair (F i) := by
  have allSteps : ∀ i, Binary (F i) ∧ (F i).coeff 0=1 ∧ Fair (F i) ∧ 0<(F i).natDegree := by
    intro i
    induction i with
    | zero => exact ⟨b0,u0,initial,positive⟩
    | succ i prev =>
      obtain ⟨bi,ui,fi,pi⟩ := prev
      have size := large i
      have shift := left i
      have data := separated_data (F i) (W i) _ _ (L i) (by omega)
        rfl rfl bi (bw i) ui (uw i)
      rw [step i]
      exact ⟨data.1,data.2.1,unequal_transfer_closed _ _ _ _ _ K base pi size (upperLarge i)
        shift (right i) rfl rfl bi (bw i) ui (uw i) fi,by omega⟩
  intro i
  obtain ⟨bi,ui,fi,_⟩ := allSteps i
  exact ⟨bi,ui,fi⟩

end Green28R03
