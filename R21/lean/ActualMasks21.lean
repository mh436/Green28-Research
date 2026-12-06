import MaskDivision21
import TraceRows21

noncomputable section
open Polynomial Finset Green28 Green28R06 Green28R16 Green28R03 Green28R17 Green28R13.Examples
namespace Green28R21

def unitMask (A : Poly) := intMask (units A)

theorem unitMask_coeff (A : Poly) (i : ℕ) : (unitMask A).coeff i=if A.coeff i=1 then 1 else 0 := by
  classical
  simp only [unitMask,mask_coeff,mem_units]

theorem unitMask_bits (A : Poly) : bitZ (unitMask A) := by
  intro i;rw [unitMask_coeff];split <;> simp

theorem mask_data {A B : Poly} {t : ℕ} (S : Single A B t) :
    let P:=unitMask A
    P.Monic ∧ P.natDegree=A.natDegree ∧ P.coeff 0=1 ∧ A=asReal P+C (A.coeff t)*X^t := by
  dsimp only
  have top : (unitMask A).coeff A.natDegree=1:=by simp only [unitMask_coeff,S.ma.coeff_natDegree,if_true]
  have deg : (unitMask A).natDegree=A.natDegree:=by
    apply le_antisymm
    · apply natDegree_le_iff_coeff_eq_zero.mpr
      intro i hi;simp [unitMask_coeff,coeff_eq_zero_of_natDegree_lt hi]
    · exact le_natDegree_of_ne_zero (top ▸ one_ne_zero)
  refine ⟨show (unitMask A).coeff (unitMask A).natDegree=1 by rwa [deg],deg,by simp [unitMask_coeff,S.a0],?_⟩
  have um : asReal (unitMask A)=ofSet (units A):=by
    ext i;simp [asReal,unitMask,coeff_map,mask_coeff,ofSet_coeff,apply_ite]
  rw [um,C_mul_X_pow_eq_monomial];exact S.decomposition

theorem reverse_bitZ {P : ℤ[X]} (h : bitZ P) : bitZ P.reverse := by
  intro i;rw [coeff_reverse];exact h _

theorem opposite_zero {A B : Poly} {t : ℕ} (S : Single A B t) :
    A.coeff (A.natDegree-t)=0 ∧ t≠A.natDegree-t := by
  have ends:=S.ends
  have z : A.coeff (A.natDegree-t)=0 := by
    by_contra nz
    have hit:=unit_pair_unique A B S.ha S.hb S.bits A.natDegree 0 (A.natDegree-t) t
      S.ma.coeff_natDegree S.b0 nz (mem_fracs.mp S.first_weight.1).1 (by omega)
    omega
  exact ⟨z,fun eq=>S.fraction.1 (eq ▸ z)⟩

theorem normalized_masks {A B : Poly} {t : ℕ} (S : Single A B t) :
    let m:=minpoly ℤ (A.coeff t)
    let P:=unitMask A
    let F:=intMask (A*B).support
    ∃ D : ℤ[X], F=maskNorm m P t*D ∧ D.coeff 0=1 ∧ bitZ F ∧
      bitZ (maskNorm m P.reverse (A.natDegree-t)*D) := by
  obtain ⟨pm,deg,p0,eq⟩:=mask_data S
  have hu:=factor_integral S.ma S.mb S.bits t
  have fe:=binary_lift S.bits
  have bits : bitZ (intMask (A*B).support):=by intro i;rw [mask_coeff];split <;> simp
  obtain ⟨D,hd⟩:=mask_divides hu S.ends.1 p0 (eq ▸ S.ma) (show asReal (unitMask A)+C (A.coeff t)*X^t ∣ asReal (intMask (A*B).support) by rw [←eq,show asReal (intMask (A*B).support)=A*B from fe];exact dvd_mul_right _ _)
  have h0 : (maskNorm (minpoly ℤ (A.coeff t)) (unitMask A) t).coeff 0=1 :=
    (mix_at_zero _ _ S.ends.1 p0 _).trans (minpoly.monic hu).coeff_natDegree
  have f0 : (intMask (A*B).support).coeff 0=1:=by simp [mask_coeff,mem_support_iff,mul_coeff_zero,S.a0,S.b0]
  rw [hd,mul_coeff_zero,h0,one_mul] at f0
  have flipped:=flip_integer (hd ▸ bits)
  rw [norm_reverse _ _ pm (minpoly.monic hu) deg S.ends.2] at flipped
  exact ⟨D,hd,f0,bits,flipped⟩

theorem short_actual_trace {A B : Poly} {t k : ℕ} (S : Single A B t)
    (deg : (minpoly ℤ (A.coeff t)).natDegree=k+2) (orient : t<A.natDegree-t) :
    -(minpoly ℤ (A.coeff t)).coeff (k+1)=0 ∨ -(minpoly ℤ (A.coeff t)).coeff (k+1)=1 := by
  let m:=minpoly ℤ (A.coeff t)
  let P:=unitMask A
  let F:=intMask (A*B).support
  obtain ⟨pm,dp,p0,_⟩:=mask_data S
  obtain ⟨D,e,d0,fb,gb⟩:=normalized_masks S
  change F=maskNorm m P t*D at e
  have nr : m.Monic:=minpoly.monic (factor_integral S.ma S.mb S.bits t)
  have e' : F=mix m P (-X^t) (k+2)*D:=by simpa only [maskNorm,deg,m] using e
  have f1 : F.coeff t=1 := by
    have hit:=S.live (mem_support_iff.mpr (S.b0 ▸ one_ne_zero))
    rw [Nat.add_zero] at hit;simp [F,mask_coeff,mem_support_iff,hit]
  have pair : P.coeff t=P.reverse.coeff t:=by
    simp only [coeff_reverse,show P.natDegree=A.natDegree from dp,revAt_le S.ends.2.le,
      P,unitMask_coeff,S.fraction.2,if_false,(opposite_zero S).1]
    norm_num
  exact short_trace m P P.reverse D orient S.ends.1 (deg ▸ nr.coeff_natDegree) p0
    (by simpa only [coeff_zero_reverse] using pm) d0 (unitMask_bits _) (reverse_bitZ (unitMask_bits _))
    (e' ▸ fb) (by simpa only [maskNorm,deg,m,P] using gb) (e' ▸ f1) pair

end Green28R21
