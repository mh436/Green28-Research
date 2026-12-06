import TrinomialRows24

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22
namespace Green28R24

theorem two_bad_values (u : ℝ) :
    Rep u 1 (-2) (1-2*u) ∧ Rep u 2 3 (1-2*u+3*u^2) := by
  constructor
  · refine ⟨1-C 2*X,natDegree_le_iff_coeff_eq_zero.mpr ?_,?_,?_⟩
    · intro i hi;simp [coeff_sub,coeff_C_mul,coeff_one,coeff_X,show i≠0 by omega,show i≠1 by omega,show 1≠i by omega]
    · norm_num [coeff_sub,coeff_C_mul,coeff_one,coeff_X]
    · simp only [map_add,map_sub,map_one,map_mul,map_pow,aeval_C,aeval_X];norm_num
  · refine ⟨1-C 2*X+C 3*X^2,natDegree_le_iff_coeff_eq_zero.mpr ?_,?_,?_⟩
    · intro i hi;simp [coeff_sub,coeff_C_mul,coeff_one,coeff_X,coeff_X_pow,show i≠0 by omega,show i≠1 by omega,show i≠2 by omega,show 1≠i by omega,show 2≠i by omega]
    · norm_num [coeff_sub,coeff_C_mul,coeff_X_pow,coeff_one,coeff_X]
    · simp only [map_add,map_sub,map_one,map_mul,map_pow,aeval_C,aeval_X];norm_num

theorem consecutive_sides {k : ℕ} {s w : Bool} (kp : 0<k) (low : k≤3)
    (eq : -towerLead k s=towerLead (k+1) w) : s=false ∧ w=false := by
  interval_cases k <;> cases s <;> cases w <;> norm_num [towerLead] at *

theorem ternary_nonsaturation {A B : Poly} {r d : ℕ} (S : Single A B r) (deg : 5≤(minpoly ℤ (A.coeff r)).natDegree)
    (du : d∈units A) (least : ∀i∈units A,i≠0 → d≤i) (rd : r<d) (long : d<2*r)
    (mask : unitMask A=1+X^d) (reverseMask : unitMask A.reverse=1+X^d) (dimension : A.natDegree=d) :
    (weightValues B).card≠2*((minpoly ℤ (A.coeff r)).natDegree-1) := by
  let u:=A.coeff r
  let R:ℤ:=r
  let D:ℤ:=d
  let b:=atZ B
  let f:=atZ (A*B)
  have rr : R<D:=by dsimp [R,D];exact_mod_cast rd
  have H : TernaryRows b f u R D:=ternary_of_real S mask
  obtain ⟨z2,z3,_,middle,last⟩:=ternary_middle H rr
  have u0:=H.pos
  have u1:=H.small
  have dp : d≠0:=by omega
  have bi (n:ℕ) : b (n:ℤ)=B.coeff n:=atZ_nat _ _
  have read₁ : b (2*D)=B.coeff (2*d):=by simpa [D] using bi (2*d)
  have read₂ : b (R+2*D)=B.coeff (r+2*d):=by simpa [R,D] using bi (r+2*d)
  have read₃ : b (2*R+2*D)=B.coeff (2*r+2*d):=by simpa [R,D] using bi (2*r+2*d)
  intro full
  by_cases one : b (2*D)=1
  · have e : B.coeff (r+2*d)=1-2*u:=by rw [←read₂,last,one];ring
    have rep:= (two_bad_values u).1
    rw [←e] at rep
    obtain ⟨s,h,_⟩:=saturated_read S du dp least full (by decide : 0<1) (by omega) (by decide) rep
    cases s <;> norm_num [towerLead] at h
  by_cases z : b (2*D)=0
  · have row:=H.row (2*R+2*D)
    rw [show 2*R+2*D-R=R+2*D by ring,show 2*R+2*D-D=2*R+D by ring] at row
    have c : b (R+2*D)=1-u:=by rw [last,z];ring
    have strict:=mul_pos u0 (show 0<b (R+2*D) by linarith only [c,u1])
    have fill:=H.filled (i:=2*R+2*D) (by linarith only [row,H.non (2*R+2*D),H.non (2*R+D),strict])
    have e : B.coeff (2*r+2*d)=1-2*u+3*u^2:=by rw [←read₃];rw [c,middle] at row;nlinarith only [fill,row]
    have rep:=(two_bad_values u).2
    rw [←e] at rep
    obtain ⟨s,h,_⟩:=saturated_read S du dp least full (by decide : 0<2) (by omega) (by decide) rep
    cases s <;> norm_num [towerLead] at h
  have live : 2*d∈fracs B:=mem_fracs.mpr (by rw [←read₁];exact ⟨z,one⟩)
  obtain ⟨k,kp,kn,side,same⟩:=saturated_towers S du dp least full (mem_image_of_mem _ live)
  have rep:=tower_rep S du dp least k side
  rw [same] at rep
  have hi:=factor_integral S.ma S.mb S.bits r
  have ceiling : k*r≤2*d:=by
    by_contra! early
    exact lead_nonzero kp side (rep_unique hi kn rep (earlier_rep S _ _ early))
  have low : k≤3:=by
    by_contra! high
    have e:=Nat.mul_le_mul_right r high
    omega
  have first : Rep u (k+1) 0 (1-u):=by
    have e:=first_tower S 1
    rw [one_mul,S.first_weight.2.1] at e
    exact rep_lift e (by omega)
  have newer:=rep_sub first (rep_raise rep)
  rw [zero_sub] at newer
  have next : B.coeff (r+2*d)=1-u-u*B.coeff (2*d):=by simpa only [read₁,read₂] using last
  rw [←next] at newer
  obtain ⟨w,label,ew⟩:=saturated_read S du dp least full (k:=k+1) (by omega) (by omega) (neg_ne_zero.mpr (lead_nonzero kp side)) newer
  obtain ⟨rfl,rfl⟩:=consecutive_sides kp low label
  simp only [loc,Bool.false_eq_true,if_false,add_zero] at same ew
  have vk : b ((k:ℤ)*R)=B.coeff (2*d):=by simpa only [R,Nat.cast_mul] using (bi (k*r)).trans same
  have vn : b (((k+1:ℕ):ℤ)*R)=B.coeff (r+2*d):=by simpa only [R,Nat.cast_mul] using (bi ((k+1)*r)).trans ew.symm
  have posk : 0<b ((k:ℤ)*R):=by rw [vk,←read₁];exact lt_of_le_of_ne (H.non _) (Ne.symm z)
  have center:=H.row (((k+1:ℕ):ℤ)*R)
  rw [show ((k+1:ℕ):ℤ)*R-R=(k:ℤ)*R by push_cast;ring] at center
  have filled:=H.filled (i:=((k+1:ℕ):ℤ)*R) (by linarith only [center,H.non (((k+1:ℕ):ℤ)*R),H.non (((k+1:ℕ):ℤ)*R-D),mul_pos u0 posk])
  rw [vn,vk,next,filled] at center
  have slot : b (((k+1:ℕ):ℤ)*R-D)=u:=by linarith only [center]
  interval_cases k
  · norm_num at slot;linarith only [slot,z2,u0]
  · norm_num at slot;linarith only [slot,z3,u0]
  · norm_num at slot
    by_cases agree : 3*r=2*d
    · have H':=ternary_of_real S.reflected reverseMask
      exact ternary_resonance H' (by rw [dimension];omega) (by rw [dimension];omega)
    have more : 3*R<2*D:=by dsimp [R,D];omega
    exact ternary_late_bit H rr more slot

theorem fifth_ternary {A B : Poly} {r d : ℕ} (S : Single A B r) (deg : (minpoly ℤ (A.coeff r)).natDegree=5)
    (du : d∈units A) (least : ∀i∈units A,i≠0 → d≤i) (rd : r<d) (long : d<2*r)
    (mask : unitMask A=1+X^d) (reverseMask : unitMask A.reverse=1+X^d) (dimension : A.natDegree=d) :
    9≤(weightValues B).card := by
  have rhs:=ternary_nonsaturation S (by omega) du least rd long mask reverseMask dimension
  have base:=normalized_spectrum S
  rw [deg] at rhs base
  omega

end Green28R24
