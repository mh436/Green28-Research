import Reverse104
import Mathlib.Algebra.Algebra.Rat
import Mathlib.RingTheory.Polynomial.RationalRoot
noncomputable section
open Polynomial Finset G103.Poly
namespace G104
variable {a : ℝ} {U V : ZP} {B : RP}

theorem Input.integral (c : Input a U V B) : IsIntegral ℤ a := by
  obtain ⟨_,ma⟩ := act_degree a c.hu c.u c.dv
  have lead := c.bin (act a U V*B).natDegree
  rw [←leadingCoeff,leadingCoeff_mul,ma.leadingCoeff,one_mul] at lead
  have mb : B.Monic := lead.resolve_left (leadingCoeff_ne_zero.mpr (nz0 c.b))
  have eq := as_int c.bin
  let F := mask (act a U V*B).support
  have e : F.map (algebraMap ℤ ℝ)=act a U V*B := eq.symm
  have fm : F.Monic := Polynomial.monic_of_injective (Int.cast_injective (α:=ℝ)) (e ▸ ma.mul mb)
  have lift := integralClosure.mem_lifts_of_monic_of_dvd_map ℝ fm ma
    (e ▸ dvd_mul_right (act a U V) B)
  obtain ⟨i,vi,_⟩ := first_one c.hv c.nv
  have value : (act a U V).coeff i=a := by
    have le := (pair_le c.am c.hb i 0).trans (cap c.bin _)
    rw [c.b,mul_one,realAct,vi,Int.cast_one,mul_one] at le
    rw [realAct,vi,Int.cast_one,mul_one]
    rcases c.hu i with h|h <;> rw [h] at le ⊢ <;> push_cast at * <;> linarith [c.pos]
  rw [←value]
  obtain ⟨v,h⟩ := (lifts_iff_coeff_lifts (act a U V)).mp lift i
  exact h ▸ v.property

theorem indep (ia : IsIntegral ℤ a) (deg : (minpoly ℤ a).natDegree=3) : Indep a := by
  intro x y z e
  let P := C x + C y*X + C z*X^2
  have zero : aeval a P = 0 := by
    simp only [P,map_add,map_mul,map_pow,aeval_X,aeval_C]
    change (x:ℝ)+y*a+z*a^2=0
    linarith
  have le : P.natDegree≤2 := by
    apply (natDegree_add_le _ _).trans
    apply max_le
    · apply (natDegree_add_le _ _).trans
      apply max_le
      · simp
      apply (natDegree_C_mul_le _ _).trans
      simp
    apply (natDegree_C_mul_le _ _).trans
    simp
  have q : P=0 := by
    by_contra n
    have := natDegree_le_of_dvd (minpoly.isIntegrallyClosed_dvd ia zero) n
    omega
  have f (i : ℕ) : P.coeff i=0 := by rw [q,coeff_zero]
  have f0 := f 0
  have f1 := f 1
  have f2 := f 2
  simp only [P,coeff_add,coeff_C_mul,coeff_X,coeff_X_pow,coeff_C] at f0 f1 f2
  norm_num at f0 f1 f2
  exact ⟨f0,f1,f2⟩

theorem relation (ia : IsIntegral ℤ a) (deg : (minpoly ℤ a).natDegree=3) :
    ∃ t m l : ℤ, a^3-t*a^2+m*a+l=0 := by
  refine ⟨-(minpoly ℤ a).coeff 2,(minpoly ℤ a).coeff 1,(minpoly ℤ a).coeff 0,?_⟩
  have top : (minpoly ℤ a).coeff 3=1 := deg ▸ (minpoly.monic ia).coeff_natDegree
  have root := minpoly.aeval ℤ a
  rw [aeval_eq_sum_range' (show (minpoly ℤ a).natDegree<4 by omega) a] at root
  simp only [sum_range_succ,sum_range_zero,top,zsmul_eq_mul,Int.cast_one,one_mul,zero_add,pow_zero,mul_one,pow_one] at root
  rw [Int.cast_neg]
  linarith

theorem Input.degree (c : Input a U V B) (deg : (minpoly ℚ a).natDegree=3) :
    (minpoly ℤ a).natDegree=3 := by
  rwa [minpoly.isIntegrallyClosed_eq_field_fractions' ℚ c.integral,
    (minpoly.monic c.integral).natDegree_map] at deg

theorem ratio (c : Input a U V B) (deg : (minpoly ℚ a).natDegree=3) : a^3+a=1 := by
  obtain ⟨t,m,l,r⟩ := relation c.integral (c.degree deg)
  exact from_relation c r (indep c.integral (c.degree deg))
end G104
#check G104.ratio
#print axioms G104.ratio
