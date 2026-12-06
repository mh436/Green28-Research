import TraceOneRows22
import QuarticRoot22

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R17 Green28R21
namespace Green28R22

theorem double_shift (N : ℤ[X]) {i v : ℕ} (fit : v≤i) :
    shifted N v (i-v)=shifted N (2*v) i := by
  by_cases bound : 2*v≤i
  · simp [shifted,bound,show v≤i-v by omega,show i-v-v=i-2*v by omega]
  · simp [shifted,bound,show ¬v≤i-v by omega]

/-- Third symmetric coefficient throughout the region t < 2a in the short
    orientation, including the signed lower endpoint for Q = 1. -/
theorem short_trace_one_third {A B : Poly} {k t a : ℕ} (S : Single A B t)
    (orient : t<A.natDegree-t) (au : a∈units A) (ap : a≠0)
    (least : ∀i∈units A,i≠0 → a≤i) (near : t<2*a)
    (deg : (minpoly ℤ (A.coeff t)).natDegree=k+4)
    (tr : (minpoly ℤ (A.coeff t)).coeff (k+3)= -1) :
    let m:=minpoly ℤ (A.coeff t);
    (-1:ℤ)≤ -m.coeff (k+1) ∧ -m.coeff (k+1)≤1+m.coeff (k+2) := by
  let s:=A.natDegree-t
  let m:=minpoly ℤ (A.coeff t)
  let P:=unitMask A
  let Q:=m.coeff (k+2)
  obtain ⟨D,H,e⟩:=actual_third_data S orient deg
  let M:=P^(k+3)*D
  let N:=P^(k+2)*D
  obtain ⟨rows,low,nt,me⟩:=trace_one_rows S au ap least near H e tr
  have pt:=S.ends.1
  have lim:=S.ends.2
  have qb : IsBit Q:=short_actual_second (k:=k+1) S deg orient
  have off (v j : ℕ) : offsets m P D k v j=shifted M v j+Q*shifted N (2*v) j:=by
    simp [offsets,tr,m,M,N,P,Q]
  have mb (v j : ℕ) (lt : j<v+2*t) : IsBit (shifted M v j):=
    shifted_bit (fun _=>(rows _ (by omega)).1)
  have nb (v j : ℕ) (lt : j<2*v+t) : -1≤shifted N (2*v) j ∧ shifted N (2*v) j≤1:=
    signed_shift (fun _=>(low _ (by omega)).1)
  have united (j) (lt : j<3*t) : IsBit (offsets m P D k t j):=by
    rw [off]
    rcases qb with z|o
    · rw [z,zero_mul,add_zero];exact mb _ _ (by omega)
    · rw [o,one_mul]
      by_cases fit : t≤j
      · rw [shifted,if_pos fit,←double_shift N fit]
        exact (rows _ (by omega)).2.1
      · simp [IsBit,shifted,fit,show ¬2*t≤j by omega]
  have eq:=H.endpoint (fun j lt=>by
    change -2≤offsets m P D k t j-offsets m P D k s j ∧ offsets m P D k t j-offsets m P D k s j≤2
    have left:=bit_bounds (united j lt)
    have mr:=bit_bounds (mb s j (by omega))
    have nr:=nb s j (by omega)
    rw [off s j]
    rcases qb with z|o
    · rw [z,zero_mul,add_zero];omega
    · rw [o,one_mul];omega)
  change 1-_= -m.coeff (k+1)+offsets m P D k t (3*t)-offsets m P D k s (3*t) at eq
  have end_l : offsets m P D k t (3*t)=1-Q:=by
    rw [off]
    simp only [shifted,if_pos (show t≤3*t by omega),if_pos (show 2*t≤3*t by omega),
      show 3*t-t=2*t by omega,show 3*t-2*t=t by omega,show M.coeff (2*t)=1-Q from me,
      show N.coeff t=0 from nt,mul_zero,add_zero]
  rw [end_l,off] at eq
  have mr:=bit_bounds (mb s (3*t) (by omega))
  have nr:=nb s (3*t) (by omega)
  have sat : ¬(shifted M s (3*t)=1 ∧ shifted N (2*s) (3*t)=1):=by
    rintro ⟨yesM,yesN⟩
    by_cases fit : 2*s≤3*t
    · rw [shifted,if_pos (by omega)] at yesM
      rw [shifted,if_pos fit] at yesN
      have nz : B.coeff (3*t-s)≠0:=ne_of_gt ((rows _ (by omega)).2.2 yesM)
      have one:= (low (3*t-2*s) (by omega)).2 yesN
      have hit:=unit_pair_unique A B S.ha S.hb S.bits A.natDegree (3*t-2*s) t (3*t-s)
        S.ma.coeff_natDegree one S.fraction.1 nz (by dsimp [s] at *;omega)
      omega
    · simp [shifted,fit] at yesN
  have g:=H.reflected (3*t)
  change -1≤ -m.coeff (k+1) ∧ -m.coeff (k+1)≤1+Q
  rcases qb with z|o <;> first | rw [z,zero_mul,add_zero] at eq | rw [o,one_mul] at eq
  all_goals omega

theorem quartic_needs_early_unit {A B : Poly} {t a : ℕ} (S : Single A B t)
    (short : t<A.natDegree-t) (au : a∈units A) (ap : a≠0)
    (least : ∀i∈units A,i≠0 → a≤i)
    (deg : (minpoly ℤ (A.coeff t)).natDegree=4) : 2*a≤t := by
  by_contra! near
  have hi:=factor_integral S.ma S.mb S.bits t
  have nz:=min_constant_nonzero hi S.fraction.1
  have tr : (minpoly ℤ (A.coeff t)).coeff 3= -1:=by
    have eq:=quartic_trace_one S.ma S.mb S.ha S.hb S.bits S.sole ((rational_min_degree hi).trans deg)
    omega
  have bounds:=short_trace_one_third (k:=0) S short au ap least near deg tr
  exact quartic_small_root deg (minpoly.monic hi) (minpoly.aeval ℤ _) nz S.positive
    (near_double S au ap least near).2 (Or.inr tr) (short_actual_second (k:=1) S deg short) bounds.1 bounds.2

end Green28R22
