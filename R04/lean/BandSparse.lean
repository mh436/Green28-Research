import BandFrame
import Unequal
import Mathlib.Order.Interval.Finset.Nat

noncomputable section
open Polynomial Finset Green28 Green28R03

namespace Green28R04

/-- Fairness of factorizations in which at least one factor has at most m
    nonzero coefficients. No bound is placed on either degree. -/
def SparseFactorThrough (m : ℕ) : Prop :=
  ∀ A B : Poly, A.Monic → B.Monic → Nonneg A → Nonneg B → Binary (A*B) →
    (A*B).coeff 0 = 1 → (A.support.card ≤ m ∨ B.support.card ≤ m) → Binary A ∧ Binary B

private theorem card_two (F : Poly) (a b c d : ℕ)
    (cover : ∀ i, F.coeff i ≠ 0 → (a ≤ i ∧ i ≤ b) ∨ (c ≤ i ∧ i ≤ d)) :
    F.support.card ≤ (b+1-a) + (d+1-c) := by
  have incl : F.support ⊆ Icc a b ∪ Icc c d := by
    intro i hi
    simpa only [Finset.mem_union,Finset.mem_Icc] using cover i (Polynomial.mem_support_iff.mp hi)
  have card := (Finset.card_le_card incl).trans (Finset.card_union_le (Icc a b) (Icc c d))
  simpa only [Nat.card_Icc] using card

private theorem card_three (F : Poly) (a b c d e f : ℕ)
    (cover : ∀ i, F.coeff i ≠ 0 →
      (a ≤ i ∧ i ≤ b) ∨ (c ≤ i ∧ i ≤ d) ∨ (e ≤ i ∧ i ≤ f)) :
    F.support.card ≤ (b+1-a) + ((d+1-c) + (f+1-e)) := by
  let U := Icc a b
  let V := Icc c d
  let W := Icc e f
  have incl : F.support ⊆ U ∪ (V ∪ W) := by
    intro i hi
    simpa only [U,V,W,Finset.mem_union,Finset.mem_Icc] using cover i (Polynomial.mem_support_iff.mp hi)
  have card := (Finset.card_le_card incl).trans (Finset.card_union_le U (V∪W))
  have upper := card.trans (Nat.add_le_add_left (Finset.card_union_le V W) U.card)
  simpa only [U,V,W,Nat.card_Icc] using upper

private theorem prefix_card (F : Poly) (p : ℕ) : (cut F (· ≤ p)).support.card ≤ p+1 := by
  have incl : (cut F (· ≤ p)).support ⊆ Finset.range (p+1) := by
    intro n mem
    have z := le_natDegree_of_ne_zero (Polynomial.mem_support_iff.mp mem)
    have deg := prefix_deg F p
    exact Finset.mem_range.mpr (by omega)
  simpa using Finset.card_le_card incl

variable {A B : Poly} {g h p s q : ℕ}

/-- A large degree deficit bounds the number of occupied sites of the shorter
    factor. A large endpoint width bounds the sites of the longer factor. -/
theorem band_outer_sparsity (c : BandFrame A B g h p) (u : BandGeometry A B g h p s q) :
    (g ≤ p → B.support.card ≤ h+2) ∧ (g ≤ q → A.support.card ≤ 2*h+3) := by
  have db := c.db
  have da := c.da
  have budget := u.budget
  have sq := u.sq
  constructor
  · intro gp
    have card := card_two B 0 q (g+q) B.natDegree (by
      intro j nz
      have bj := u.bBand j nz
      have bound := le_natDegree_of_ne_zero nz
      omega)
    omega
  · intro gq
    have card := card_three A 0 p (g+p) s (3*g+h) A.natDegree (by
      intro i nz
      have ai := u.aBand i nz
      have bound := le_natDegree_of_ne_zero nz
      omega)
    omega

/-- The two translated support gaps give two end bands and a single possible
    middle band. If the middle band can exist, their total size is bounded by h. -/
theorem band_central_sparsity (c : BandFrame A B g h p) (u : BandGeometry A B g h p s q)
    {sr qr : ℕ} (v : BandGeometry A.reverse B.reverse g h p sr qr)
    (small : p+q+qr ≤ h) : B.support.card ≤ h-p+3 := by
  have db := c.db
  have card := card_three B 0 q (g+q) (g+h-p-qr) (B.natDegree-qr) B.natDegree (by
    intro j nz
    have jb := le_natDegree_of_ne_zero nz
    have z : B.reverse.coeff (B.natDegree-j) ≠ 0 := by
      rwa [coeff_reverse,revAt_le (by omega),show B.natDegree-(B.natDegree-j)=j by omega]
    have f := u.bBand j nz
    have t := v.bBand _ z
    omega)
  omega

private theorem front_binary (c : BandFrame A B g h p) (u : BandGeometry A B g h p s q)
    (gp : p < g) (gq : q < g) (fair : Fair (cut (A*B) (· ≤ g+h)))
    (sparse : SparseFactorThrough (2*h+3)) : Binary (cut B (· ≤ q)) := by
  have budget := u.budget
  have pure (m : ℕ) (enough : p+q ≤ m) (a : m < g+p) (b : m < g+q) :
      cut (A*B) (· ≤ m) = cut A (· ≤ p) * cut B (· ≤ q) := by
    apply cut_mul
    intro i j ai bj
    have ab := u.aBand i ai
    have bb := u.bBand j bj
    omega
  by_cases wide : h < p ∧ h < q
  · have eq := pure (g+h) budget (by omega) (by omega)
    have bc := eq ▸ cut_bin (A*B) (· ≤ g+h) c.bf
    have mons := monic_prefix_factors _ _ p q c.ha c.hb c.a0 c.b0 c.ua c.ub bc
    exact (fair _ _ mons.1 mons.2 (cut_nn _ _ c.ha) (cut_nn _ _ c.hb) eq.symm).2
  · have eq := pure (p+q) le_rfl (by omega) (by omega)
    have bc := eq ▸ cut_bin (A*B) (· ≤ p+q) c.bf
    have mons := monic_prefix_factors _ _ p q c.ha c.hb c.a0 c.b0 c.ua c.ub bc
    apply (sparse _ _ mons.1 mons.2 (cut_nn _ _ c.ha) (cut_nn _ _ c.hb) bc
      (by simp [mul_coeff_zero,c.a0,c.b0]) ?_).2
    have a := prefix_card A p
    have b := prefix_card B q
    omega

/-- With a bounded sparse-factor input, a crossing product is fair for every
    layer. The support bound depends only on h. -/
theorem band_crossing_transfer (c : BandFrame A B g h p) (cross : BandCrossing A B g h)
    (front : Fair (cut (A*B) (· ≤ g+h))) (back : Fair (down (A*B) (4*g+h)))
    (sparse : SparseFactorThrough (2*h+3)) : Binary B := by
  obtain ⟨s,q,u⟩ := c.bands cross
  have cr := c.reflected
  obtain ⟨sr,qr,v⟩ := cr.bands (c.reflected_crossing cross)
  have clean (ab : A.support.card ≤ 2*h+3 ∨ B.support.card ≤ 2*h+3) :=
    (sparse A B c.ma c.mb c.ha c.hb c.bf (by simp [mul_coeff_zero,c.a0,c.b0]) ab).2
  by_cases gp : g ≤ p
  · exact clean (Or.inr ((band_outer_sparsity c u).1 gp |>.trans (by omega)))
  by_cases gq : g ≤ q
  · exact clean (Or.inl ((band_outer_sparsity c u).2 gq))
  by_cases gr : g ≤ qr
  · have ar := (band_outer_sparsity cr v).2 gr
    have bb := (sparse _ _ cr.ma cr.mb cr.ha cr.hb cr.bf
      (by simp [mul_coeff_zero,cr.a0,cr.b0]) (Or.inl ar)).2
    exact (bit_reflect B B.natDegree).1 bb
  by_cases inner : p+q+qr ≤ h
  · exact clean (Or.inr ((band_central_sparsity c u v inner).trans (by omega)))
  have f := front_binary c u (by omega) (by omega) front sparse
  have t := front_binary cr v (by omega) (by omega) (c.reflected_prefix_fair back) sparse
  intro j
  by_cases z : B.coeff j = 0
  · exact Or.inl z
  by_cases l : j ≤ q
  · simpa only [coeff_cut,if_pos l] using f j
  have jb := le_natDegree_of_ne_zero z
  have backeq : B.reverse.coeff (B.natDegree-j)=B.coeff j := by
    rw [coeff_reverse,revAt_le (by omega),show B.natDegree-(B.natDegree-j)=j by omega]
  have rb := v.bBand (B.natDegree-j) (backeq ▸ z)
  have fb := u.bBand j z
  have db := c.db
  have jqr : B.natDegree-j ≤ qr := by omega
  simpa only [coeff_cut,if_pos jqr,backeq] using t (B.natDegree-j)

private theorem band_orient (A B : Poly) (g h : ℕ) (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bf : Binary (A*B)) (unit : (A*B).coeff 0=1)
    (degree : A.natDegree+B.natDegree=5*g+2*h) (small : B.natDegree ≤ 2*g+h)
    (gap : ∀ n, (A*B).coeff n ≠ 0 → n ≤ 2*g+h ∨ 3*g+h ≤ n)
    (low : Fair (cut (A*B) (· ≤ 2*g+h))) (front : Fair (cut (A*B) (· ≤ g+h)))
    (back : Fair (down (A*B) (4*g+h))) (sparse : SparseFactorThrough (2*h+3)) :
    Binary A ∧ Binary B := by
  rw [mul_coeff_zero] at unit
  have ab := one_pair (ha 0) (hb 0) (coeff_bound A B mb ha hb bf 0)
    (coeff_bound B A ma hb ha (by rwa [mul_comm B A]) 0) unit
  let p := 2*g+h-B.natDegree
  have c : BandFrame A B g h p := ⟨ma,mb,ha,hb,bf,ab.1,ab.2,by dsimp [p]; omega,
    by dsimp [p]; omega,gap⟩
  have binary : Binary B := by
    by_cases cross : BandCrossing A B g h
    · exact band_crossing_transfer c cross front back sparse
    · exact c.closed cross low
  exact ⟨binary_cofactor A B mb binary ha hb bf,binary⟩

theorem band_sparse_intrinsic (F : Poly) (g h : ℕ)
    (bf : Binary F) (unit : F.coeff 0=1) (degree : F.natDegree=5*g+2*h)
    (gap : ∀ n, F.coeff n ≠ 0 → n ≤ 2*g+h ∨ 3*g+h ≤ n)
    (low : Fair (cut F (· ≤ 2*g+h))) (front : Fair (cut F (· ≤ g+h)))
    (back : Fair (down F (4*g+h))) (sparse : SparseFactorThrough (2*h+3)) : Fair F := by
  intro A B ma mb ha hb eq
  subst F
  have degs := (ma.natDegree_mul mb).symm.trans degree
  have an : A.coeff 0 ≠ 0 := by intro z; simp [mul_coeff_zero,z] at unit
  have bn : B.coeff B.natDegree ≠ 0 := mb.coeff_natDegree ▸ one_ne_zero
  have bd := gap _ (nonzero_sum A B ha hb an bn)
  by_cases sm : B.natDegree≤2*g+h
  · exact band_orient A B g h ma mb ha hb bf unit degs sm gap low front back sparse
  · rw [mul_comm A B] at bf unit gap low front back
    exact (band_orient B A g h mb ma hb ha bf unit (by omega) (by omega) gap low front back sparse).symm

/-- At every layer h with k>h, the same two windows and a sparse-factor bound
    independent of k suffice, together with fairness of the lower block. -/
theorem band_sparse_two_blocks (V W : Poly) (k h : ℕ) (hk : h < k)
    (dv : V.natDegree=2*k-h) (dw : W.natDegree=2*k-h) (bv : Binary V) (bw : Binary W)
    (v0 : V.coeff 0=1) (w0 : W.coeff 0=1) (fv : Fair V)
    (front : Fair (cut V (· ≤ k))) (back : Fair (down W (k-h)))
    (sparse : SparseFactorThrough (2*h+3)) : Fair (V+X^(3*k-2*h)*W) := by
  let g := k-h
  have kg : k=g+h := by dsimp [g]; omega
  have d : 2*k-h=2*g+h := by omega
  have l : 3*k-2*h=3*g+h := by omega
  let F := V+X^(3*g+h)*W
  obtain ⟨bf,u,df,gap,cv⟩ := separated_data V W (2*g+h) (2*g+h) (3*g+h)
    (by omega) (dv.trans d) (dw.trans d) bv bw v0 w0
  have low_eq : cut F (· ≤ g+h)=cut V (· ≤ k) := by
    ext n
    by_cases nk : n≤k
    · simp [F,kg,show n≤g+h by omega,coeff_X_pow_mul',show ¬3*g+h≤n by omega]
    · simp [kg,show ¬n≤g+h by omega]
  have high_eq : down F (4*g+h)=down W (k-h) := by
    ext n
    have lo : V.coeff (n+(4*g+h))=0 := coeff_eq_zero_of_natDegree_lt (by omega)
    simp only [coeff_down,F,coeff_add,lo,zero_add,coeff_X_pow_mul',if_pos (by omega : 3*g+h≤n+(4*g+h))]
    congr 1
    omega
  rw [l]
  exact band_sparse_intrinsic F g h bf u (df.trans (by omega)) gap (cv ▸ fv)
    (low_eq ▸ front) (high_eq ▸ back) sparse

end Green28R04
