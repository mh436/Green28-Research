import Overlap

noncomputable section
open Polynomial Green28

namespace Green28R03

/-- The lowest nonzero coefficients of both factors are units even if the
    constant coefficient of their binary product is zero. -/
theorem fair_of_reverse_any (F : Poly) (bf : Binary F) (hr : Fair F.reverse) : Fair F := by
  intro A B ma mb ha hb eq
  subst F
  have nz := (ma.mul mb).ne_zero
  have unit := (bf (A*B).natTrailingDegree).resolve_left (coeff_natTrailingDegree_ne_zero.mpr nz)
  change (A*B).trailingCoeff=1 at unit
  rw [trailingCoeff_mul] at unit
  have ab := one_pair (ha A.natTrailingDegree) (hb B.natTrailingDegree)
    (coeff_bound A B mb ha hb bf _) (coeff_bound B A ma hb ha (by rwa [mul_comm B A]) _) unit
  have revA : A.reverse.Monic := (reverse_leadingCoeff (f := A)).trans ab.1
  have revB : B.reverse.Monic := (reverse_leadingCoeff (f := B)).trans ab.2
  have out := hr A.reverse B.reverse revA revB
    (fun n => (coeff_reverse A n).symm ▸ ha _) (fun n => (coeff_reverse B n).symm ▸ hb _)
    (reverse_mul_of_domain A B).symm
  exact ⟨(bit_reflect _ _).1 out.1,(bit_reflect _ _).1 out.2⟩

/-- Fairness survives fixed-width reflection in both directions, including zero padding. -/
theorem fair_fixed_reflect_iff (F : Poly) (t : ℕ) (bf : Binary F) (f0 : F.coeff 0=1)
    (degree : F.natDegree ≤ t) : Fair (reflect t F) ↔ Fair F := by
  refine ⟨fair_from_reflected F t bf f0 degree,?_⟩
  intro fair
  apply fair_of_reverse_any _ ((bit_reflect F t).2 bf)
  have inv : (reflect t F).reverse=F := by
    ext i
    rw [coeff_reverse,degree_reflect_unit F t degree f0,coeff_reflect,revAt_invol]
  rwa [inv]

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
theorem one_step_two_blocks_either (V W : Poly) (k : ℕ) (hk : 2 ≤ k)
    (dv : V.natDegree=2*k-1) (dw : W.natDegree=2*k-1) (bv : Binary V) (bw : Binary W)
    (v0 : V.coeff 0=1) (w0 : W.coeff 0=1) (choice : Fair V ∨ Fair W)
    (lo : Fair (cut V (· ≤ k))) (hi : Fair (down W (k-1))) :
    Fair (V + X^(3*k-2)*W) := by
  rcases choice with fv|fw
  · exact one_step_two_blocks V W k hk dv dw bv bw v0 w0 fv lo hi
  have mon (G : Poly) (bg : Binary G) (g0 : G.coeff 0=1) : G.Monic := by
    have ng : G ≠ 0 := by intro z; simp [z] at g0
    exact (bg _).resolve_left (by rw [coeff_natDegree]; exact leadingCoeff_ne_zero.mpr ng)
  have fbin : Binary (V+X^(3*k-2)*W) := by
    intro n
    by_cases up : 3*k-2≤n
    · have vz : V.coeff n=0 := coeff_eq_zero_of_natDegree_lt (by omega)
      simpa [coeff_X_pow_mul',up,vz] using bw (n-(3*k-2))
    · simpa [coeff_X_pow_mul',up] using bv n
  apply fair_of_reverse_any _ fbin
  rw [reverse_blocks V W (2*k-1) (3*k-2) (by omega) dv dw (mon W bw w0).ne_zero]
  apply one_step_two_blocks W.reverse V.reverse k hk
    ((degree_reflect_unit W _ le_rfl w0).trans dw) ((degree_reflect_unit V _ le_rfl v0).trans dv)
    ((bit_reflect _ _).2 bw) ((bit_reflect _ _).2 bv)
    (by simpa only [coeff_zero_reverse] using mon W bw w0)
    (by simpa only [coeff_zero_reverse] using mon V bv v0) ((Green28R02.fairness_reversal W bw w0).2 fw)
  · apply reversed_prefix W k (by omega) bw (mon W bw w0)
    rwa [show W.natDegree-k=k-1 by omega]
  · rw [← show V.natDegree-k=k-1 by omega]
    exact reversed_suffix V k (by omega) bv v0 lo

end Green28R03
