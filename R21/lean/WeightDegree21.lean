import FactorIntegers21
import WeightRelation
import WeightRing
import QuadraticExclusion20
import Mathlib.FieldTheory.Minpoly.IsIntegrallyClosed
import Mathlib.RingTheory.Polynomial.RationalRoot
import Mathlib.RingTheory.PowerBasis
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.Algebra.Algebra.Rat

noncomputable section
open Finset Polynomial Green28 Green28R17 Green28R18
namespace Green28R21

theorem rational_min_degree {u : ℝ} (hu : IsIntegral ℤ u) :
    (minpoly ℚ u).natDegree=(minpoly ℤ u).natDegree:=by
  rw [minpoly.isIntegrallyClosed_eq_field_fractions' ℚ hu,(minpoly.monic hu).natDegree_map]

theorem single_degree_lt_values {A B : Poly} {t : ℕ} (H : Single A B t) :
    (minpoly ℤ (A.coeff t)).natDegree<(weightValues B).card := by
  classical
  let u:=A.coeff t
  let W:=weightValues B
  obtain ⟨c,⟨z,hz,nz⟩,rel⟩:=H.dependent_weights
  let S:=Submodule.span ℚ (↑(W.erase z):Set ℝ)
  have other (w : ℝ) (hw : w∈W.erase z) : w∈S:=Submodule.subset_span hw
  have times (w : ℝ) (hw : w∈W.erase z) : (c w:ℝ)*w∈S:=by
    simpa only [Rat.smul_def,Rat.cast_intCast] using S.smul_mem ((c w:ℤ):ℚ) (other _ hw)
  have sm : (∑w∈W.erase z,(c w:ℝ)*w)∈S:=S.sum_mem times
  have re:=sum_erase_add (s:=W) (f:=fun w=>(c w:ℝ)*w) hz
  change (∑w∈W,(c w:ℝ)*w)=0 at rel
  change (∑w∈W.erase z,(c w:ℝ)*w)+(c z:ℝ)*z=∑w∈W,(c w:ℝ)*w at re
  rw [rel] at re
  have cz : (c z:ℝ)*z∈S:=by rw [show (c z:ℝ)*z= -(∑w∈W.erase z,(c w:ℝ)*w) by linarith only [re,rel]];exact S.neg_mem sm
  have zs : z∈S:=by
    have e:=S.smul_mem (((c z:ℤ):ℚ)⁻¹) cz
    simpa [Rat.smul_def,←mul_assoc,show (c z:ℝ)≠0 by exact_mod_cast nz] using e
  have inc : AddSubgroup.closure (W:Set ℝ) ≤ S.toAddSubgroup:=(AddSubgroup.closure_le _).mpr (by
    intro w hw;by_cases e : w=z
    · exact e ▸ zs
    · exact other _ (mem_erase.mpr ⟨e,hw⟩))
  have powers (n : ℕ) : u^n∈S:=by
    apply inc
    rw [show AddSubgroup.closure (W:Set ℝ)=(Subring.closure ({u}:Set ℝ)).toAddSubgroup from H.weight_ring]
    exact (Subring.closure ({u}:Set ℝ)).pow_mem (Subring.subset_closure (Set.mem_singleton u)) n
  let v (i : Fin (minpoly ℚ u).natDegree) : S:=⟨u^(i:ℕ),powers _⟩
  have ind : LinearIndependent ℚ v:=LinearIndependent.of_comp S.subtype (linearIndependent_pow (K:=ℚ) u)
  have lim:=ind.fintype_card_le_finrank
  have cap:=finrank_span_finset_le_card (R:=ℚ) (W.erase z)
  change FiniteDimensional.finrank ℚ S≤(W.erase z).card at cap
  rw [Fintype.card_fin,rational_min_degree (factor_integral H.ma H.mb H.bits t)] at lim
  have lt:=card_erase_lt_of_mem hz
  exact lt_of_le_of_lt (lim.trans cap) lt

theorem single_degree_ge_three {A B : Poly} {t : ℕ} (H : Single A B t) :
    3≤(minpoly ℤ (A.coeff t)).natDegree := by
  let u:=A.coeff t
  let m:=minpoly ℤ u
  have hu:=factor_integral H.ma H.mb H.bits t
  have pos : 0<m.natDegree:=minpoly.natDegree_pos hu
  by_contra! small
  change m.natDegree<3 at small
  rcases (show m.natDegree=1 ∨ m.natDegree=2 by omega) with one|two
  · obtain ⟨z,eq⟩:=minpoly.natDegree_eq_one_iff.mp one
    exact fractional_irrational H (z:ℚ) (by simpa [u] using eq.symm)
  · have zero : aeval u m=0:=minpoly.aeval ℤ u
    have top : m.coeff 2=1:=two ▸ (minpoly.monic hu).coeff_natDegree
    rw [aeval_eq_sum_range' small u] at zero
    simp only [sum_range_succ,sum_range_zero,top,map_one,zero_add,pow_zero,mul_one,pow_one,one_mul] at zero
    apply Green28R20.normalized_not_quadratic H (-(m.coeff 1)) (m.coeff 0)
    push_cast
    change u^2= -(m.coeff 1:ℝ)*u-(m.coeff 0:ℝ)
    simp only [zsmul_eq_mul,Int.cast_one,one_mul,mul_one] at zero
    linarith

end Green28R21
