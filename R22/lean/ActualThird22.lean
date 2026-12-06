import TwoTowers22
import ThirdCompare22

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R17 Green28R21
namespace Green28R22

structure ThirdData (m P D : ℤ[X]) (k t s : ℕ) : Prop where
  short : t<s
  positive : 0<t
  mon : m.coeff (k+4)=1
  p0 : P.coeff 0=1
  d0 : D.coeff 0=1
  r0 : P.reverse.coeff 0=1
  mask : bitZ P
  forward : bitZ (mix m P (-X^t) (k+4)*D)
  reflected : bitZ (mix m P.reverse (-X^s) (k+4)*D)
  ends_eq : P.coeff (3*t)=P.reverse.coeff (3*t)
  filled : (mix m P (-X^t) (k+4)*D).coeff (3*t)=1

theorem actual_third_data {A B : Poly} {k t : ℕ} (S : Single A B t) (orient : t<A.natDegree-t)
    (deg : (minpoly ℤ (A.coeff t)).natDegree=k+4) :
    let m:=minpoly ℤ (A.coeff t)
    let P:=unitMask A
    ∃ D : ℤ[X], ThirdData m P D k t (A.natDegree-t) ∧
      intMask (A*B).support=mix m P (-X^t) (k+4)*D := by
  dsimp only
  let m:=minpoly ℤ (A.coeff t)
  let P:=unitMask A
  let F:=intMask (A*B).support
  obtain ⟨pm,dp,p0,_⟩:=mask_data S
  obtain ⟨D,e,d0,fb,gb⟩:=normalized_masks S
  have eq : F=mix m P (-X^t) (k+4)*D:=by simpa only [F,m,P,maskNorm,deg] using e
  have top : m.coeff (k+4)=1:=deg ▸ (minpoly.monic (factor_integral S.ma S.mb S.bits t)).coeff_natDegree
  have tpos:=S.ends.1
  have two : B.coeff (2*t)≠0:=(mem_fracs.mp (fractional_rep S (by decide : 0<2)
    (by have :=normalized_degree_ge_four S;omega) (by decide) (first_tower S 2))).1
  have three : B.coeff (3*t)≠0:=(mem_fracs.mp (triple_position S)).1
  have fp : P.coeff (3*t)=0:=by rw [show 3*t=t+2*t by omega];exact occupied_unit_zero S two
  have rp : P.reverse.coeff (3*t)=0:=by
    by_cases fit : 3*t≤A.natDegree
    · rw [coeff_reverse,show P.natDegree=A.natDegree from dp,revAt_le fit]
      change (unitMask A).coeff _=0
      rw [unitMask_coeff,if_neg]
      intro one
      have hit:=unit_pair_unique A B S.ha S.hb S.bits A.natDegree 0 (A.natDegree-3*t) (3*t)
        S.ma.coeff_natDegree S.b0 (one ▸ one_ne_zero) three (by omega)
      omega
    · exact coeff_eq_zero_of_natDegree_lt ((reverse_natDegree_le P).trans_lt (by rw [show P.natDegree=A.natDegree from dp];omega))
  have filled : F.coeff (3*t)=1:=by
    have val:=S.live (mem_support_iff.mpr two)
    simp [show 3*t=t+2*t by omega,F,mask_coeff,mem_support_iff,val]
  exact ⟨D,⟨orient,tpos,top,p0,d0,by simpa only [coeff_zero_reverse] using pm,
    unitMask_bits _,eq ▸ fb,by simpa only [maskNorm,deg,m,P] using gb,fp.trans rp.symm,eq ▸ filled⟩,eq⟩

theorem ThirdData.endpoint {m P D : ℤ[X]} {k t s : ℕ} (H : ThirdData m P D k t s)
    (bounds : ∀j<3*t,-2≤offsets m P D k t j-offsets m P D k s j ∧
      offsets m P D k t j-offsets m P D k s j≤2) :
    1-(mix m P.reverse (-X^s) (k+4)*D).coeff (3*t) =
      -m.coeff (k+1)+offsets m P D k t (3*t)-offsets m P D k s (3*t) :=
  third_compare H.short H.positive H.mon H.p0 H.r0 H.d0 H.mask (reverse_bitZ H.mask)
    H.forward H.reflected bounds H.ends_eq H.filled

def IsBit (z : ℤ) : Prop:= z=0 ∨ z=1

theorem shifted_bit {P : ℤ[X]} {v j : ℕ} (h : v≤j → IsBit (P.coeff (j-v))) :
    IsBit (shifted P v j) := by
  by_cases fit : v≤j
  · simpa only [shifted,if_pos fit] using h fit
  · simp [IsBit,shifted,fit]

theorem bit_bounds {z : ℤ} (h : IsBit z) : 0≤z ∧ z≤1:=by rcases h with h|h <;> omega

end Green28R22
