import WeightRelation

namespace Green28R17

/-- Trace, norm and conjugate bound for the four-term slice leave four possible pairs. -/
theorem four_quadratic_candidates {u v : ℝ} {b c : ℤ}
    (positive : 0<u) (below : u<1) (lo : -3≤v) (hi : v≤3)
    (trace : (b:ℝ)=u+v) (norm : (c:ℝ)=u*v) (nonzero : c≠0) :
    (b= -1 ∧ c= -1) ∨ (b= -2 ∧ c= -1) ∨ (b= -2 ∧ c= -2) ∨ (b=3 ∧ c=1) := by
  have rb1 : (-3:ℝ)<b := by linarith only [trace,positive,lo]
  have rb2 : (b:ℝ)<4 := by linarith only [trace,below,hi]
  have rc1 : (-3:ℝ)<c := by
    have e:=mul_le_mul_of_nonneg_left lo positive.le
    nlinarith only [norm,e,below]
  have rc2 : (c:ℝ)<3 := by
    have e:=mul_le_mul_of_nonneg_left hi positive.le
    nlinarith only [norm,e,below]
  have ib1 : (-3:ℤ)<b := by exact_mod_cast rb1
  have ib2 : b<4 := by exact_mod_cast rb2
  have ic1 : (-3:ℤ)<c := by exact_mod_cast rc1
  have ic2 : c<3 := by exact_mod_cast rc2
  by_cases neg : c<0
  · have cn : (c:ℝ)<0 := by exact_mod_cast neg
    have vn : v<0 := by
      by_contra! h;have e:=mul_nonneg positive.le h;linarith only [e,norm,cn]
    have sign:=mul_pos (sub_pos.mpr below) (show 0<1-v by linarith only [vn])
    have rc : 0<1-(b:ℝ)+c := by nlinarith only [trace,norm,sign]
    have ic : (0:ℤ)<1-b+c := by exact_mod_cast rc
    omega
  · have ci : 1≤c := by omega
    have cr : (1:ℝ)≤c := by exact_mod_cast ci
    have vl : 1<v := by
      by_contra! h
      have e:=mul_le_mul_of_nonneg_left h positive.le
      nlinarith only [e,norm,cr,below]
    have sign:=mul_pos (sub_pos.mpr below) (sub_pos.mpr vl)
    have rc : 1-(b:ℝ)+c<0 := by nlinarith only [trace,norm,sign]
    have ic : (1:ℤ)-b+c<0 := by exact_mod_cast rc
    omega

end Green28R17
