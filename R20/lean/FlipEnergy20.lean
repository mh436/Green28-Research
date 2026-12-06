import Coordinates19
noncomputable section
open Finset Polynomial Green28
namespace Green28R20

theorem fixed_energy (P : Poly) (N : ℕ) :
    (P*reflect N P).coeff N=∑ n∈range (N+1),P.coeff n^2 := by
  rw [coeff_mul,Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk]
  apply sum_congr rfl
  intro n hn
  have le:=mem_range_succ_iff.mp hn
  rw [coeff_reflect,revAt_le (by omega : N-n≤N),show N-(N-n)=n by omega]
  exact (sq _).symm

theorem flip_energy (A B : Poly) :
    (∑ n∈range (A.natDegree+B.natDegree+1),((A.reverse*B).coeff n)^2)=
    ∑ n∈range (A.natDegree+B.natDegree+1),((A*B).coeff n)^2 := by
  rw [←fixed_energy,←fixed_energy,reflect_mul _ _ (reverse_natDegree_le A) le_rfl,
    reflect_mul _ _ le_rfl le_rfl]
  have rr : reflect A.natDegree A.reverse=A:=by
    ext n
    rw [coeff_reflect,coeff_reverse,revAt_invol]
  rw [rr]
  change (A.reverse*B*(A*B.reverse)).coeff _=(A*B*(A.reverse*B.reverse)).coeff _
  congr 1
  ac_rfl

theorem flip_mass (A B : Poly) :
    (∑ n∈range (A.natDegree+B.natDegree+1),(A.reverse*B).coeff n)=
    ∑ n∈range (A.natDegree+B.natDegree+1),(A*B).coeff n := by
  have mass (P : Poly) {n : ℕ} (lt : P.natDegree<n) :
      (∑ i∈range n,P.coeff i)=P.eval 1:=by
    simpa using (eval_eq_sum_range' lt (1:ℝ)).symm
  have lo:=natDegree_mul_le (p:=A) (q:=B)
  have hi:=natDegree_mul_le (p:=A.reverse) (q:=B)
  have aa:=reverse_natDegree_le A
  rw [mass _ (by omega),mass _ (by omega),eval_mul,eval_mul]
  letI : Invertible (1:ℝ):=invertibleOne
  have rv:=eval₂_reverse_mul_pow (RingHom.id ℝ) (1:ℝ) A
  have eq : A.reverse.eval 1=A.eval 1:=by simpa using rv
  rw [eq]

theorem flip_energy_zero (A B : Poly) (bits : Binary (A*B)) :
    (∑ n∈range (A.natDegree+B.natDegree+1),(((A.reverse*B).coeff n)^2-(A.reverse*B).coeff n))=0 := by
  rw [sum_sub_distrib,flip_energy,flip_mass,←sum_sub_distrib]
  apply sum_eq_zero
  intro n _
  rcases bits n with h|h <;> rw [h] <;> norm_num

end Green28R20
