import ProofPrefix
import ProofReverse

noncomputable section
open Polynomial Green28

namespace Green28R03

/-- Both end windows suffice in the crossing case at the first overlap. -/
theorem Frame.crossing_binary {A B : Poly} {h p : ℕ} (c : Frame A B h p) (hh : 2≤h)
    (cross : Crossing A B h) (lo : Fair (cut (A*B) (· ≤ h+1)))
    (hi : Fair (down (A*B) (4*h+1))) : Binary B := by
  by_cases pz : p=0
  · subst p
    obtain ⟨s,q,g⟩ := c.bands cross
    exact zero_deficit c hh g
  have hp : 0<p := by omega
  intro j
  by_cases jz : B.coeff j=0
  · exact Or.inl jz
  have jb := le_natDegree_of_ne_zero jz
  by_cases left : j<h
  · exact low_indices c hh hp cross lo j left
  by_cases right : B.natDegree-j<h
  · have back := low_indices c.reflected hh hp (c.reflected_crossing cross)
      (c.reflected_prefix_fair hi) (B.natDegree-j) right
    rwa [coeff_reverse,revAt_le (by omega),show B.natDegree-(B.natDegree-j)=j by omega] at back
  have db := c.db
  have one : p=1 := by omega
  have jh : j=h := by omega
  subst p
  subst j
  exact middle_index c hh cross lo

private theorem oriented (A B : Poly) (h : ℕ) (hh : 2≤h)
    (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B)
    (bf : Binary (A*B)) (unit : (A*B).coeff 0=1)
    (degrees : A.natDegree+B.natDegree=5*h+2) (sm : B.natDegree≤2*h+1)
    (gap : ∀ n, (A*B).coeff n ≠ 0 → n≤2*h+1 ∨ 3*h+1≤n)
    (low : Fair (cut (A*B) (· ≤ 2*h+1))) (lo : Fair (cut (A*B) (· ≤ h+1)))
    (hi : Fair (down (A*B) (4*h+1))) : Binary A ∧ Binary B := by
  rw [mul_coeff_zero] at unit
  have ab := one_pair (ha 0) (hb 0) (coeff_bound A B mb ha hb bf 0)
    (coeff_bound B A ma hb ha (by rwa [mul_comm B A]) 0) unit
  let p := 2*h+1-B.natDegree
  have c : Frame A B h p := ⟨ma,mb,ha,hb,bf,ab.1,ab.2,by dsimp [p]; omega,
    by dsimp [p]; omega,gap⟩
  have bb : Binary B := by
    by_cases cross : Crossing A B h
    · exact c.crossing_binary hh cross lo hi
    · exact c.closed cross low
  exact ⟨binary_cofactor _ _ mb bb ha hb bf,bb⟩

/-- The product itself need only obey the gap, both degree constraints, and the three
    fairness hypotheses. There is no support requirement at either gap endpoint. -/
theorem one_step_intrinsic (F : Poly) (h : ℕ) (bf : Binary F) (unit : F.coeff 0=1)
    (deg : F.natDegree=5*h+2) (gap : ∀ n, F.coeff n ≠ 0 → n≤2*h+1 ∨ 3*h+1≤n)
    (low : Fair (cut F (· ≤ 2*h+1))) (lo : Fair (cut F (· ≤ h+1)))
    (hi : Fair (down F (4*h+1))) : Fair F := by
  by_cases small : h<2
  · exact fair_degree_ten F bf (by omega)
  intro A B ma mb ha hb eq
  subst F
  have degs := (ma.natDegree_mul mb).symm.trans deg
  have an : A.coeff 0 ≠ 0 := by intro z; simp [mul_coeff_zero,z] at unit
  have bn : B.coeff B.natDegree ≠ 0 := mb.coeff_natDegree ▸ one_ne_zero
  have bd := gap _ (nonzero_sum A B ha hb an bn)
  by_cases sm : B.natDegree≤2*h+1
  · exact oriented A B h (by omega) ma mb ha hb bf unit degs sm gap low lo hi
  · rw [mul_comm A B] at bf unit gap low lo hi
    exact (oriented B A h (by omega) mb ma hb ha bf unit (by omega) (by omega)
      gap low lo hi).symm

private theorem two_blocks_in_h (V W : Poly) (h : ℕ) (hh : 0<h)
    (dv : V.natDegree=2*h+1) (dw : W.natDegree=2*h+1) (bv : Binary V) (bw : Binary W)
    (v0 : V.coeff 0=1) (w0 : W.coeff 0=1) (fv : Fair V)
    (lo : Fair (cut V (· ≤ h+1))) (hi : Fair (down W h)) :
    Fair (V + X^(3*h+1)*W) := by
  let F := V + X^(3*h+1)*W
  have below (n : ℕ) (hn : n<3*h+1) : F.coeff n=V.coeff n := by
    simp [F,coeff_X_pow_mul',Nat.not_le.mpr hn]
  have above (n : ℕ) (hn : 3*h+1≤n) : F.coeff n=W.coeff (n-(3*h+1)) := by
    have z : V.coeff n=0 := coeff_eq_zero_of_natDegree_lt (by omega)
    simp [F,coeff_X_pow_mul',hn,z]
  have wz : W≠0 := by intro e; simp [e] at w0
  have top : F.coeff (5*h+2) ≠ 0 := by
    rw [above _ (by omega),show 5*h+2-(3*h+1)=2*h+1 by omega,← dw,coeff_natDegree]
    exact leadingCoeff_ne_zero.mpr wz
  have df : F.natDegree=5*h+2 := by
    apply natDegree_eq_of_le_of_coeff_ne_zero _ top
    apply natDegree_le_iff_coeff_eq_zero.mpr
    intro n hn
    rw [above n (by omega)]
    exact coeff_eq_zero_of_natDegree_lt (by omega)
  have same (t : ℕ) (ht : t≤2*h+1) : cut F (· ≤ t)=cut V (· ≤ t) := by
    ext n
    by_cases nt : n≤t
    · simp [nt,below n (by omega)]
    · simp [nt]
  have low : cut F (· ≤ 2*h+1)=V := by
    rw [same _ le_rfl]
    ext n
    by_cases nt : n≤2*h+1
    · simp [nt]
    · simp [nt,coeff_eq_zero_of_natDegree_lt (p := V) (by omega : V.natDegree<n)]
  have high : down F (4*h+1)=down W h := by
    ext n
    rw [coeff_down,coeff_down,above _ (by omega)]
    congr 1
    omega
  apply one_step_intrinsic F h _ ((below 0 (by omega)).trans v0) df _
    (low.symm ▸ fv) ((same (h+1) (by omega)).symm ▸ lo) (high.symm ▸ hi)
  · intro n
    by_cases hn : n<3*h+1
    · rw [below n hn]; exact bv n
    · rw [above n (by omega)]; exact bw _
  · intro n nz
    by_cases hn : 3*h+1≤n
    · exact Or.inr hn
    · rw [below n (by omega)] at nz
      have := le_natDegree_of_ne_zero nz
      exact Or.inl (by omega)

/-- At d=2k-1 and L=3k-2, the same original end windows of length k+1 suffice. -/
theorem one_step_two_blocks (V W : Poly) (k : ℕ) (hk : 2 ≤ k)
    (dv : V.natDegree = 2*k-1) (dw : W.natDegree = 2*k-1) (bv : Binary V) (bw : Binary W)
    (v0 : V.coeff 0 = 1) (w0 : W.coeff 0 = 1) (fv : Fair V)
    (lo : Fair (cut V (· ≤ k))) (hi : Fair (down W (k-1))) :
    Fair (V + X^(3*k-2) * W) := by
  let h := k-1
  have kh : k=h+1 := by dsimp [h]; omega
  have d : 2*k-1=2*h+1 := by omega
  have l : 3*k-2=3*h+1 := by omega
  rw [l]
  exact two_blocks_in_h V W h (by omega) (dv.trans d) (dw.trans d) bv bw v0 w0 fv (kh ▸ lo) hi

end Green28R03
