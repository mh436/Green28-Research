import TruncatedInverse24

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22
namespace Green28R24

abbrev actualWord (A B : Poly) : ℤ[X] := intMask (A*B).support

theorem actual_quotient_row {A B : Poly} {t N : ℕ} (S : Single A B t) {I : ℤ[X]}
    (v : InverseAt (unitMask A) I N) (R : ℤ[X]) (i : ℕ) (small : i<N) :
    (asReal R*B).coeff i=((R*I*actualWord A B).coeff i:ℝ)-
      A.coeff t*slot (asReal (R*I)*B) t i := by
  have word : asReal (actualWord A B)=A*B:=binary_lift S.bits
  have pol : asReal (R*I*actualWord A B)=(asReal R*B)*asReal (unitMask A*I)+
      C (A.coeff t)*(X^t*(asReal (R*I)*B)):=by
    simp only [asReal,Polynomial.map_mul] at word ⊢
    rw [word]
    conv_lhs => rw [(mask_data S).2.2.2]
    simp only [asReal];ring
  have h:=congrArg (fun U:Poly=>U.coeff i) pol
  simp only [coeff_add,coeff_C_mul,coeff_X_pow_mul',as_real_coeff] at h
  rw [v.real_prefix _ small] at h
  change _=_-A.coeff t*(if t≤i then (asReal (R*I)*B).coeff (i-t) else 0)
  linarith only [h]

theorem column_read_weighted {A B : Poly} {t N : ℕ} (S : Single A B t) {I : ℤ[X]}
    (v : InverseAt (unitMask A) I N) (R : ℤ[X]) {j : ℕ} (before : j<t) (k : ℕ)
    (small : k*t+j<N) :
    Rep (A.coeff t) k ((-1:ℤ)^k*(R*I^(k+1)*actualWord A B).coeff j)
      ((asReal R*B).coeff (k*t+j)) := by
  induction k generalizing R with
  | zero =>
    have e:=actual_quotient_row S v R j (by simpa using small)
    rw [show slot (asReal (R*I)*B) t j=0 by simp [slot,not_le_of_gt before],mul_zero,sub_zero] at e
    exact ⟨C ((R*I*actualWord A B).coeff j),by simp,by simp,by simpa using e.symm⟩
  | succ k ih =>
    have lt : k*t+j<N:=by rw [Nat.succ_mul] at small;omega
    have past:=ih (R*I) lt
    have eq:=actual_quotient_row S v R ((k+1)*t+j) small
    rw [show slot (asReal (R*I)*B) t ((k+1)*t+j)=(asReal (R*I)*B).coeff (k*t+j) by
      simp only [slot,Nat.succ_mul,if_pos (show t≤k*t+t+j by omega),show k*t+t+j-t=k*t+j by omega]] at eq
    rw [eq]
    have rep:=rep_sub (rep_integer (A.coeff t) (Nat.succ_pos k) ((R*I*actualWord A B).coeff ((k+1)*t+j))) (rep_raise past)
    have pol : R*I*I^(k+1)*actualWord A B=R*I^(k+1+1)*actualWord A B:=by rw [pow_succ I (k+1)];ring
    rw [pol] at rep
    convert rep using 1
    rw [pow_succ (-1:ℤ) k];ring

theorem column_read {A B : Poly} {t N : ℕ} (S : Single A B t) {I : ℤ[X]}
    (v : InverseAt (unitMask A) I N) {j : ℕ} (before : j<t) (k : ℕ) (small : k*t+j<N) :
    Rep (A.coeff t) k ((-1:ℤ)^k*(I^k*(I*actualWord A B)).coeff j) (B.coeff (k*t+j)) := by
  have h:=column_read_weighted S v 1 before k small
  have e : I^k*(I*actualWord A B)=I^(k+1)*actualWord A B:=by rw [pow_succ];ring
  simpa [e,asReal] using h

end Green28R24
