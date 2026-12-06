import ActualLow21
import SecondBit21

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R17
namespace Green28R21

theorem orient_single {A B : Poly} {t : ℕ} (S : Single A B t) :
    ∃ U V : Poly,∃ j,Single U V j ∧ j<U.natDegree-j ∧ U.coeff j=A.coeff t := by
  have cut:=S.ends
  have off:=(opposite_zero S).2
  by_cases short : t<A.natDegree-t
  · exact ⟨A,B,t,S,short,rfl⟩
  · have deg : A.reverse.natDegree=A.natDegree:=by
      apply le_antisymm (reverse_natDegree_le A)
      apply le_natDegree_of_ne_zero
      rw [coeff_reverse,revAt_le le_rfl,Nat.sub_self,S.a0];exact one_ne_zero
    refine ⟨A.reverse,B.reverse,A.natDegree-t,S.reflected,?_,?_⟩
    · rw [deg];omega
    · rw [coeff_reverse,revAt_le (by omega),show A.natDegree-(A.natDegree-t)=t by omega]

theorem occupied_unit_zero {A B : Poly} {t z : ℕ} (S : Single A B t) (nz : B.coeff z≠0) :
    (unitMask A).coeff (t+z)=0 := by
  rw [unitMask_coeff,if_neg]
  intro unit
  have eq:=unit_pair_unique A B S.ha S.hb S.bits (t+z) 0 t z unit S.b0 S.fraction.1 nz (by omega)
  exact S.fraction.2 (eq ▸ unit)

theorem short_actual_second {A B : Poly} {t k : ℕ} (S : Single A B t)
    (deg : (minpoly ℤ (A.coeff t)).natDegree=k+3) (orient : t<A.natDegree-t) :
    (minpoly ℤ (A.coeff t)).coeff (k+1)=0 ∨ (minpoly ℤ (A.coeff t)).coeff (k+1)=1 := by
  let m:=minpoly ℤ (A.coeff t)
  let P:=unitMask A
  let F:=intMask (A*B).support
  let s:=A.natDegree-t
  have ts : t<s:=orient
  have ends:=S.ends
  obtain ⟨pm,dp,p0,ae⟩:=mask_data S
  obtain ⟨D,e,d0,fb,gb⟩:=normalized_masks S
  have e' : F=mix m P (-X^t) (k+3)*D:=by simpa only [F,m,P,maskNorm,deg] using e
  have be : A*B=asReal (mix m P (-X^t) (k+3)*D):=by rw [←e'];exact (binary_lift S.bits).symm
  have top : m.coeff (k+3)=1:=deg ▸ (minpoly.monic (factor_integral S.ma S.mb S.bits t)).coeff_natDegree
  obtain ⟨lo,mt,nz⟩:=actual_low S top p0 d0 ae be
  have early (i) (lt : i<t) : (P^(k+2)*D).coeff i=0 ∨ (P^(k+2)*D).coeff i=1:=by
    obtain ⟨val,bits⟩:=lo i lt;rw [val] at bits;exact_mod_cast bits
  have gap : shifted (P^(k+2)*D) s (2*t)=0:=by
    by_cases present : s≤2*t
    · have l : 2*t-s<t:=by omega
      have z : B.coeff (2*t-s)≠1:=by
        intro one
        have hit:=unit_pair_unique A B S.ha S.hb S.bits A.natDegree (2*t-s) t (2*t)
          S.ma.coeff_natDegree one S.fraction.1 nz (by dsimp [s] at *;omega)
        omega
      obtain ⟨eq,b⟩:=lo _ l
      rw [shifted,if_pos present]
      exact_mod_cast (eq.symm.trans (b.resolve_right z))
    · simp [shifted,present]
  have pz : P.coeff (2*t)=0:=by
    rw [two_mul];exact occupied_unit_zero S (mem_fracs.mp S.first_weight.1).1
  have rz : P.reverse.coeff (2*t)=0:=by
    rw [coeff_reverse,show P.natDegree=A.natDegree from dp,revAt_le (by omega)]
    change (unitMask A).coeff _=0
    rw [unitMask_coeff,if_neg]
    intro one
    have hit:=unit_pair_unique A B S.ha S.hb S.bits A.natDegree 0 (A.natDegree-2*t) (2*t)
      S.ma.coeff_natDegree S.b0 (one ▸ one_ne_zero) nz (by omega)
    omega
  have f1 : F.coeff (2*t)=1:=by
    have hit:=S.live (mem_support_iff.mpr (mem_fracs.mp S.first_weight.1).1)
    simp [F,mask_coeff,mem_support_iff,two_mul,hit]
  exact second_bit ts ends.1 top p0 (by simpa only [coeff_zero_reverse] using pm) d0
    (unitMask_bits A) (reverse_bitZ (unitMask_bits A)) (e' ▸ fb)
    (by simpa only [maskNorm,deg,m,P,s] using gb) (short_actual_trace S (k:=k+1) deg orient)
    early mt gap (pz.trans rz.symm) (e' ▸ f1)

end Green28R21
