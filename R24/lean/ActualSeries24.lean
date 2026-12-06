import SignedRead24

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22
namespace Green28R24

/-- The polynomial variable represents the strictly fractional real coefficient. -/
def rowSeries (I F : ℤ[X]) (r : ℕ) (R : ℤ[X]) (i : ℤ) : ℕ → ℤ[X]
  | 0 => C (atZ (R*I*F) i)
  | k+1 => C (atZ (R*I*F) i) - X*rowSeries I F r (R*I) (i-r) k

theorem series_deg (I F : ℤ[X]) (r : ℕ) (R : ℤ[X]) (i : ℤ) (k : ℕ) :
    (rowSeries I F r R i k).natDegree≤k := by
  induction k generalizing R i with
  | zero => simp [rowSeries]
  | succ k ih =>
    rw [rowSeries]
    apply (natDegree_sub_le _ _).trans (max_le ?_ ?_)
    · simp
    · exact natDegree_mul_le.trans (by rw [natDegree_X];have :=ih (R*I) (i-r);omega)

theorem series_coeff (I F : ℤ[X]) (r : ℕ) (R : ℤ[X]) (i : ℤ) (k l : ℕ) (fit : l≤k) :
    (rowSeries I F r R i k).coeff l=(-1:ℤ)^l*atZ (R*I^(l+1)*F) (i-(l:ℤ)*r) := by
  induction k generalizing l R i with
  | zero => rw [show l=0 by omega];simp [rowSeries]
  | succ k ih =>
    cases l with
    | zero => simp [rowSeries,coeff_sub,mul_coeff_zero]
    | succ l =>
      rw [rowSeries,coeff_sub,coeff_C,if_neg (by omega),coeff_X_mul,ih (R*I) (i-r) l (by omega)]
      have idx : i-r-(l:ℤ)*r=i-((l+1:ℕ):ℤ)*r:=by push_cast;ring
      rw [idx,show R*I*I^(l+1)*F=R*I^(l+1+1)*F by rw [pow_succ I (l+1)];ring,pow_succ (-1:ℤ) l];ring

theorem series_actual {A B : Poly} {r N : ℕ} {I : ℤ[X]} (S : Single A B r)
    (v : InverseAt (unitMask A) I N) (R : ℤ[X]) (i : ℤ) (k : ℕ)
    (fit : i<N) (low : i<((k+1:ℕ):ℤ)*r) :
    aeval (A.coeff r) (rowSeries I (actualWord A B) r R i k)=atZ (asReal R*B) i := by
  have e:=real_quotient_row S v R fit
  induction k generalizing R i with
  | zero =>
    rw [rowSeries,aeval_C];change (atZ (R:=ℤ) (R*I*actualWord A B) i:ℝ)=_
    rw [atZ_neg _ (by norm_num at low;omega : i-(r:ℤ)<0),mul_zero,add_zero] at e
    exact e
  | succ k ih =>
    rw [rowSeries,map_sub,map_mul,aeval_X,aeval_C]
    have idx : i-(r:ℤ)<((k+1:ℕ):ℤ)*r:=by
      push_cast at low ⊢
      nlinarith only [low]
    rw [ih (R*I) (i-r) (by omega) idx (real_quotient_row S v _ (by omega))]
    change (atZ (R:=ℤ) (R*I*actualWord A B) i:ℝ)-_=_
    linarith only [e]

theorem lower_monic_rep {u : ℝ} {m f : ℤ[X]} {n : ℕ}
    (dm : m.natDegree=n+1) (mm : m.Monic) (root : aeval u m=0) (df : f.natDegree≤n+1) :
    Rep u n (f.coeff n-f.coeff (n+1)*m.coeff n) (aeval u f) := by
  let h:=f-C (f.coeff (n+1))*m
  have top : m.coeff (n+1)=1:=dm ▸ mm.coeff_natDegree
  refine ⟨h,natDegree_le_iff_coeff_eq_zero.mpr ?_,by simp [h,coeff_sub,coeff_C_mul],by simp [h,root]⟩
  intro j hj
  by_cases eq : j=n+1
  · simp [h,coeff_sub,coeff_C_mul,eq,top]
  · simp [h,coeff_sub,coeff_C_mul,coeff_eq_zero_of_natDegree_lt (show f.natDegree<j by omega),
      coeff_eq_zero_of_natDegree_lt (show m.natDegree<j by omega)]

end Green28R24
