import LayerPrefix

noncomputable section
open Polynomial Green28 Green28R03

namespace Green28R04

private theorem oriented (A B : Poly) (h : ℕ) (hh : 2≤h)
    (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B)
    (bf : Binary (A*B)) (unit : (A*B).coeff 0=1)
    (degrees : A.natDegree+B.natDegree=5*h+4) (sm : B.natDegree≤2*h+2)
    (gap : ∀ n, (A*B).coeff n ≠ 0 → n≤2*h+2 ∨ 3*h+2≤n)
    (low : Fair (cut (A*B) (· ≤ 2*h+2))) (lo : Fair (cut (A*B) (· ≤ h+2)))
    (hi : Fair (down (A*B) (4*h+2))) : Binary A ∧ Binary B := by
  rw [mul_coeff_zero] at unit
  have ab := one_pair (ha 0) (hb 0) (coeff_bound A B mb ha hb bf 0)
    (coeff_bound B A ma hb ha (by rwa [mul_comm B A]) 0) unit
  let p := 2*h+2-B.natDegree
  have c : LayerFrame A B h p := ⟨ma,mb,ha,hb,bf,ab.1,ab.2,by dsimp [p]; omega,
    by dsimp [p]; omega,gap⟩
  have bb : Binary B := by
    by_cases cross : LayerCrossing A B h
    · exact c.crossing_binary hh cross lo hi
    · exact c.closed cross low
  exact ⟨binary_cofactor _ _ mb bb ha hb bf,bb⟩

/-- The product itself need only obey the gap, both degree constraints, and the three
    fairness hypotheses. There is no support requirement at either gap endpoint. -/
theorem second_layer_intrinsic (F : Poly) (h : ℕ) (bf : Binary F) (unit : F.coeff 0=1)
    (deg : F.natDegree=5*h+4) (gap : ∀ n, F.coeff n ≠ 0 → n≤2*h+2 ∨ 3*h+2≤n)
    (low : Fair (cut F (· ≤ 2*h+2))) (lo : Fair (cut F (· ≤ h+2)))
    (hi : Fair (down F (4*h+2))) : Fair F := by
  by_cases small : h<2
  · exact fair_degree_ten F bf (by omega)
  intro A B ma mb ha hb eq
  subst F
  have degs := (ma.natDegree_mul mb).symm.trans deg
  have an : A.coeff 0 ≠ 0 := by intro z; simp [mul_coeff_zero,z] at unit
  have bn : B.coeff B.natDegree ≠ 0 := mb.coeff_natDegree ▸ one_ne_zero
  have bd := gap _ (nonzero_sum A B ha hb an bn)
  by_cases sm : B.natDegree≤2*h+2
  · exact oriented A B h (by omega) ma mb ha hb bf unit degs sm gap low lo hi
  · rw [mul_comm A B] at bf unit gap low lo hi
    exact (oriented B A h (by omega) mb ma hb ha bf unit (by omega) (by omega)
      gap low lo hi).symm

private theorem two_blocks_in_h (V W : Poly) (h : ℕ) (hh : 0<h)
    (dv : V.natDegree=2*h+2) (dw : W.natDegree=2*h+2) (bv : Binary V) (bw : Binary W)
    (v0 : V.coeff 0=1) (w0 : W.coeff 0=1) (fv : Fair V)
    (lo : Fair (cut V (· ≤ h+2))) (hi : Fair (down W h)) :
    Fair (V + X^(3*h+2)*W) := by
  let F := V + X^(3*h+2)*W
  have below (n : ℕ) (hn : n<3*h+2) : F.coeff n=V.coeff n := by
    simp [F,coeff_X_pow_mul',Nat.not_le.mpr hn]
  have above (n : ℕ) (hn : 3*h+2≤n) : F.coeff n=W.coeff (n-(3*h+2)) := by
    have z : V.coeff n=0 := coeff_eq_zero_of_natDegree_lt (by omega)
    simp [F,coeff_X_pow_mul',hn,z]
  have wz : W≠0 := by intro e; simp [e] at w0
  have top : F.coeff (5*h+4) ≠ 0 := by
    rw [above _ (by omega),show 5*h+4-(3*h+2)=2*h+2 by omega,← dw,coeff_natDegree]
    exact leadingCoeff_ne_zero.mpr wz
  have df : F.natDegree=5*h+4 := by
    apply natDegree_eq_of_le_of_coeff_ne_zero _ top
    apply natDegree_le_iff_coeff_eq_zero.mpr
    intro n hn
    rw [above n (by omega)]
    exact coeff_eq_zero_of_natDegree_lt (by omega)
  have same (t : ℕ) (ht : t≤2*h+2) : cut F (· ≤ t)=cut V (· ≤ t) := by
    ext n
    by_cases nt : n≤t
    · simp [nt,below n (by omega)]
    · simp [nt]
  have low : cut F (· ≤ 2*h+2)=V := by
    rw [same _ le_rfl]
    ext n
    by_cases nt : n≤2*h+2
    · simp [nt]
    · simp [nt,coeff_eq_zero_of_natDegree_lt (p := V) (by omega : V.natDegree<n)]
  have high : down F (4*h+2)=down W h := by
    ext n
    rw [coeff_down,coeff_down,above _ (by omega)]
    congr 1
    omega
  apply second_layer_intrinsic F h _ ((below 0 (by omega)).trans v0) df _
    (low.symm ▸ fv) ((same (h+2) (by omega)).symm ▸ lo) (high.symm ▸ hi)
  · intro n
    by_cases hn : n<3*h+2
    · rw [below n hn]; exact bv n
    · rw [above n (by omega)]; exact bw _
  · intro n nz
    by_cases hn : 3*h+2≤n
    · exact Or.inr hn
    · rw [below n (by omega)] at nz
      have := le_natDegree_of_ne_zero nz
      exact Or.inl (by omega)

/-- At d=2k-2 and L=3k-4, the same original end windows of length k+1 suffice. -/
theorem second_layer_two_blocks (V W : Poly) (k : ℕ) (hk : 3 ≤ k)
    (dv : V.natDegree = 2*k-2) (dw : W.natDegree = 2*k-2) (bv : Binary V) (bw : Binary W)
    (v0 : V.coeff 0 = 1) (w0 : W.coeff 0 = 1) (fv : Fair V)
    (lo : Fair (cut V (· ≤ k))) (hi : Fair (down W (k-2))) :
    Fair (V + X^(3*k-4) * W) := by
  let h := k-2
  have kh : k=h+2 := by dsimp [h]; omega
  have d : 2*k-2=2*h+2 := by omega
  have l : 3*k-4=3*h+2 := by omega
  rw [l]
  exact two_blocks_in_h V W h (by omega) (dv.trans d) (dw.trans d) bv bw v0 w0 fv (kh ▸ lo) hi


private theorem reversed_prefix (F : Poly) (k : ℕ) (fk : k≤F.natDegree)
    (bf : Binary F) (mf : F.Monic) (fair : Fair (down F (F.natDegree-k))) :
    Fair (cut F.reverse (· ≤ k)) := by
  apply fair_from_reflected (cut F.reverse (· ≤ k)) k (cut_bin _ _ ((bit_reflect _ _).2 bf))
  · simpa only [coeff_cut,if_pos (Nat.zero_le _),coeff_zero_reverse] using mf
  · exact prefix_deg _ _
  · rwa [reflect_prefix_reverse F k fk]

private theorem reversed_suffix (F : Poly) (k : ℕ) (fk : k≤F.natDegree)
    (bf : Binary F) (f0 : F.coeff 0=1) (fair : Fair (cut F (· ≤ k))) :
    Fair (down F.reverse (F.natDegree-k)) := by
  have rd : F.reverse.natDegree=F.natDegree := degree_reflect_unit F _ le_rfl f0
  have inv : F.reverse.reverse = F := by ext i; simp only [coeff_reverse,rd,revAt_invol]
  have id := reflect_prefix_reverse F.reverse k (rd.symm ▸ fk)
  rw [inv,rd] at id
  rw [← id]
  exact (fair_fixed_reflect_iff (cut F (· ≤ k)) k (cut_bin _ _ bf) (by simp [f0])
    (prefix_deg F k)).2 fair

private theorem reverse_blocks (V W : Poly) (d L : ℕ) (gap : d<L)
    (dv : V.natDegree=d) (dw : W.natDegree=d) (wn : W≠0) :
    (V+X^L*W).reverse=W.reverse+X^L*V.reverse := by
  have high : (X^L*W).natDegree=L+d := by
    rw [(monic_X_pow L : (X^L : Poly).Monic).natDegree_mul' wn,natDegree_X_pow,dw]
  have deg : (V+X^L*W).natDegree=L+d := by
    rw [natDegree_add_eq_right_of_natDegree_lt (by omega : V.natDegree<(X^L*W).natDegree),high]
  rw [reverse,deg,reflect_add]
  have r1 : reflect L (1 : Poly)=X^L := by simpa using (reflect_C (1 : ℝ) L)
  have r2 : reflect L (X^L : Poly)=1 := by simp [reflect_monomial]
  have rv := reflect_mul (1 : Poly) V (F := L) (by simp) dv.le
  have rw' := reflect_mul (X^L : Poly) W (F := L) (by simp) dw.le
  simp only [one_mul,r1] at rv
  rw [rv,rw',r2,one_mul,add_comm]
  simp only [reverse,dv,dw]

/-- Either whole block may supply fairness even when only the individual original
    end windows are assumed fair. -/
theorem second_layer_two_blocks_either (V W : Poly) (k : ℕ) (hk : 3 ≤ k)
    (dv : V.natDegree=2*k-2) (dw : W.natDegree=2*k-2) (bv : Binary V) (bw : Binary W)
    (v0 : V.coeff 0=1) (w0 : W.coeff 0=1) (choice : Fair V ∨ Fair W)
    (lo : Fair (cut V (· ≤ k))) (hi : Fair (down W (k-2))) :
    Fair (V + X^(3*k-4)*W) := by
  rcases choice with fv|fw
  · exact second_layer_two_blocks V W k hk dv dw bv bw v0 w0 fv lo hi
  have mon (G : Poly) (bg : Binary G) (g0 : G.coeff 0=1) : G.Monic := by
    have ng : G ≠ 0 := by intro z; simp [z] at g0
    exact (bg _).resolve_left (by rw [coeff_natDegree]; exact leadingCoeff_ne_zero.mpr ng)
  have fbin : Binary (V+X^(3*k-4)*W) := by
    intro n
    by_cases up : 3*k-4≤n
    · have vz : V.coeff n=0 := coeff_eq_zero_of_natDegree_lt (by omega)
      simpa [coeff_X_pow_mul',up,vz] using bw (n-(3*k-4))
    · simpa [coeff_X_pow_mul',up] using bv n
  apply fair_of_reverse_any _ fbin
  rw [reverse_blocks V W (2*k-2) (3*k-4) (by omega) dv dw (mon W bw w0).ne_zero]
  apply second_layer_two_blocks W.reverse V.reverse k hk
    ((degree_reflect_unit W _ le_rfl w0).trans dw) ((degree_reflect_unit V _ le_rfl v0).trans dv)
    ((bit_reflect _ _).2 bw) ((bit_reflect _ _).2 bv)
    (by simpa only [coeff_zero_reverse] using mon W bw w0)
    (by simpa only [coeff_zero_reverse] using mon V bv v0) ((Green28R02.fairness_reversal W bw w0).2 fw)
  · apply reversed_prefix W k (by omega) bw (mon W bw w0)
    rwa [show W.natDegree-k=k-2 by omega]
  · rw [← show V.natDegree-k=k-2 by omega]
    exact reversed_suffix V k (by omega) bv v0 lo


end Green28R04
