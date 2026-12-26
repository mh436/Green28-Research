import Marks106R
import Signs106

/- The distance and location restrictions of the early cubic argument are
   meaningful even when the light set has more than three elements. -/
noncomputable section
open Polynomial Finset G103.Poly G104 G105
namespace G106Audit
variable {U V R W : ZP} {s t k D : ℕ} {a : ℝ} {B : RP}

theorem spacing (d : Bridge U V R W) (hs : First s V) (ht : First t W) (st : s<t) :
    2*t ≤ 3*s := by
  obtain ⟨n,c⟩ := G105.cut (U:=U) (R:=R) hs ht st
  have early := (errSign ht d.h.raw.hu d.h.raw.hv d.h.raw.u (d.arrives c)).1
  by_cases h : 2*t ≤ 3*s
  · exact h
  exact d.bound_t hs ht st (c.f.mono (by omega)) (c.g.mono (by omega))

theorem get_readings (c : Input a U V B) (deg : (minpoly ℚ a).natDegree=3)
    (tv : First t (reflect U.natDegree V)) :
    ∃ R W, Nonempty (Bridge U V R W) ∧ First t W := by
  obtain ⟨R,W,⟨d⟩⟩ := G105.build c (G104.indep c.integral (c.degree deg)) (G104.ratio c deg)
    (mask_bits _) (as_int c.bin)
  obtain ⟨i,hw⟩ := G105.existsFirst d.h.raw.hv d.h.raw.v d.h.raw.nv
  have dg := d.width hw
  have dg' := gapTop c.hv c.nv c.dv.le tv
  have h : i=t := by omega
  subst i
  exact ⟨R,W,⟨d⟩,hw⟩

/-- The marker is on V itself, not only on an auxiliary mask. The slot on
    the near side is occupied exactly when the heavy slot at k is occupied. -/
theorem near_marker (c : Input a U V B) (deg : (minpoly ℚ a).natDegree=3)
    (sv : First s V) (tv : First t (reflect U.natDegree V)) (st : s<t) :
    2*t ≤ 3*s ∧ ∃ k, 0<k ∧ 2*t+k≤5*s ∧ s+t+2*k<U.natDegree ∧
      V.coeff (s+k)=U.coeff k ∧
      V.coeff (s+k)+V.coeff (U.natDegree-(t+k))=1 := by
  obtain ⟨R,W,⟨d⟩,tw⟩ := get_readings c deg tv
  obtain ⟨k,pk,limit,change,readU,_,prev⟩ := d.distinguish sv tw st
  obtain ⟨span,_,bit⟩ := original_marker c.dv.le (d.h.raw.dv.le.trans d.deg.le)
    c.hv d.h.raw.hv d.corr sv tw tv st prev change
  rw [coeff_reflect,revAt_le (by omega)] at bit
  exact ⟨spacing d sv tw st,k,pk,by omega,span,readU,bit⟩

/-- An asymmetric pair of internal locations exists in either orientation.
    This statement makes no assumption on the cardinality of V. -/
theorem marker (c : Input a U V B) (deg : (minpoly ℚ a).natDegree=3)
    (sv : First s V) (tv : First t (reflect U.natDegree V)) :
    s ≠ t ∧ 2*max s t ≤ 3*min s t ∧ ∃ k, 0<k ∧ 2*max s t + k ≤ 5*min s t ∧
      2*k+s < V.natDegree ∧ V.coeff (s+k)+V.coeff (V.natDegree-k)=1 := by
  obtain ⟨R,W,⟨d⟩,tw⟩ := get_readings c deg tv
  have ne := d.different sv tw
  have span := d.width tw
  refine ⟨ne,?_⟩
  rcases lt_or_gt_of_ne ne with st|ts
  · obtain ⟨ratio,k,pk,dist,h,_,row⟩ := near_marker c deg sv tv st
    rw [max_eq_right st.le,min_eq_left st.le]
    rw [show U.natDegree-(t+k)=V.natDegree-k by omega] at row
    exact ⟨ratio,k,pk,dist,by omega,row⟩
  have flip := (G104.ends c.hu c.u c.dv c.v).1
  have rev : First s (reflect (reflect U.natDegree U).natDegree (reflect U.natDegree V)) := by
    rwa [flip,twice]
  obtain ⟨ratio,k,pk,dist,h,_,row⟩ := near_marker c.reverse deg tv rev ts
  rw [max_eq_left ts.le,min_eq_right ts.le]
  rw [flip] at h row
  rw [coeff_reflect,coeff_reflect,revAt_le (show t+k≤U.natDegree by omega),
    revAt_le (Nat.sub_le _ _),Nat.sub_sub_self (by omega),
    show U.natDegree-(t+k)=V.natDegree-k by omega,add_comm] at row
  exact ⟨ratio,k,pk,dist,by omega,row⟩

end G106Audit
