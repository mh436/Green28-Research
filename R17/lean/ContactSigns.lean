import FractionRows

noncomputable section
open Finset Polynomial Green28 Green28R03 Green28R06
namespace Green28R17

private theorem two_pair_lower {A B : Poly} (H : Normalized A B) (i j k l : Nat)
    (distinct : i≠k) (same : k+l=i+j) :
    A.coeff i*B.coeff j+A.coeff k*B.coeff l≤(A*B).coeff (i+j) := by
  classical
  let W : Nat×Nat→ℝ:=fun p=>A.coeff p.1*B.coeff p.2
  have ne : (i,j)≠(k,l) := fun eq=>distinct (congrArg Prod.fst eq)
  have sub : ({(i,j),(k,l)} : Finset (Nat×Nat))⊆antidiagonal (i+j) := by
    intro p hp
    rcases mem_insert.mp hp with h|h
    · exact h ▸ mem_antidiagonal.mpr rfl
    · exact (mem_singleton.mp h) ▸ mem_antidiagonal.mpr same
  have le:=sum_le_sum_of_subset_of_nonneg sub (f:=W) (fun p _ _=>mul_nonneg (H.ha p.1) (H.hb p.2))
  simpa [W,ne,coeff_mul] using le

theorem axis_upper {A B : Poly} (H : Normalized A B) {i : Nat} (nz : i≠0) :
    A.coeff i+B.coeff i≤1 := by
  have le:=two_pair_lower H i 0 0 i nz (by omega)
  simp only [H.a0,H.b0,zero_add,add_zero,one_mul,mul_one] at le
  exact le.trans ((H.bits i).elim (fun e=>e.le.trans zero_le_one) (fun e=>e.le))

/-- R is the sum of every contribution other than the two displayed positive-axis cross cells. -/
theorem cross_sign_bound {A B : Poly} (H : Normalized A B) {i j : Nat}
    (i0 : i≠0) (j0 : j≠0) (ij : i≠j) (ai : A.coeff i≠0) (bj : B.coeff j≠0) :
    let R:=(A*B).coeff (i+j)-(A.coeff i*B.coeff j+A.coeff j*B.coeff i)
    0≤R ∧ (2*A.coeff i-1)*(2*A.coeff j-1)≤2*R-1 := by
  obtain hj:=axis_upper H j0
  obtain hi:=axis_upper H i0
  have lo:=two_pair_lower H i j j i ij (by omega)
  have bit:=(H.bits (i+j)).resolve_left (nonzero_sum A B H.ha H.hb ai bj)
  have a:=mul_nonneg (H.ha i) (sub_nonneg.mpr hj)
  have b:=mul_nonneg (H.ha j) (sub_nonneg.mpr hi)
  dsimp;constructor
  · exact sub_nonneg.mpr lo
  · rw [bit];nlinarith only [a,b]

theorem triangle_sign {a b c : ℝ}
    (ab : a*b<0) (bc : b*c<0) (ca : c*a<0) : False := by
  rcases mul_neg_iff.mp ab with h|h <;> rcases mul_neg_iff.mp bc with k|k <;>
    rcases mul_neg_iff.mp ca with l|l <;> rcases h with ⟨_,_⟩ <;>
    rcases k with ⟨_,_⟩ <;> rcases l with ⟨_,_⟩ <;> linarith
end Green28R17
