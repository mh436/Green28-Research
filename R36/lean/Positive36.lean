import Split36
import Mathlib.Topology.Algebra.Polynomial
import Mathlib.Topology.Order.IntermediateValue

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R04 Green28R06 Green28R16 Green28R17
open Green28R21 Green28R27 Green28R29 Green28R30 Green28R32 Green28R35 FiniteDimensional
namespace Green28R36

variable {F G A B : Poly}

theorem evalReverse (one : F.coeff 0=1) : F.reverse.eval 1=F.eval 1 := by
  simp only [eval_eq_sum_range,one_pow,mul_one,revDegree F one]
  apply Eq.trans _ (sum_range_reflect (fun i=>F.coeff i) (F.natDegree+1))
  apply sum_congr rfl
  intro i hi
  have le := Nat.le_of_lt_succ (mem_range.mp hi)
  rw [coeff_reverse,revAt_le le,Nat.add_sub_cancel]

theorem noRoot (bits : Binary F) (one : F.coeff 0=1) (div : G ∣ F)
    {x : ℝ} (hx : 0≤x) : G.eval x≠0 := by
  have pos : 0<F.eval x := by
    rw [eval_eq_sum_range]
    apply Finset.sum_pos'
    · intro i _
      have nn : 0≤F.coeff i := by rcases bits i with e|e <;> simp [e]
      exact mul_nonneg nn (pow_nonneg hx _)
    exact ⟨0,mem_range.mpr (Nat.succ_pos _),by rw [one,pow_zero,one_mul];exact zero_lt_one⟩
  obtain ⟨Q,e⟩ := div
  intro z
  rw [e,eval_mul,z,zero_mul] at pos
  exact lt_irrefl _ pos

theorem leadPositive (bits : Binary F) (mon : F.Monic) (one : F.coeff 0=1)
    (div : G ∣ F) (g0 : G.coeff 0=1) : 0<G.leadingCoeff := by
  have u : 0<G.eval 1 := by
    by_contra! bad
    have v : 0≤G.eval 0 := by rw [←coeff_zero_eq_eval_zero,g0];exact zero_le_one
    obtain ⟨x,hx,y⟩ := intermediate_value_Icc' (zero_le_one : (0:ℝ)≤1)
      G.continuous.continuousOn (show (0:ℝ)∈Set.Icc (G.eval 1) (G.eval 0) from ⟨bad,v⟩)
    exact noRoot bits one div hx.1 y
  by_contra! bad
  have b : Binary F.reverse := (bit_reflect _ _).2 bits
  have c : F.reverse.coeff 0=1 := by rw [coeff_zero_reverse,mon.leadingCoeff]
  have d : G.reverse ∣ F.reverse := by
    obtain ⟨Q,e⟩ := div
    exact ⟨Q.reverse,by rw [e,reverse_mul_of_domain]⟩
  have v : G.reverse.eval 0≤0 := by rw [←coeff_zero_eq_eval_zero,coeff_zero_reverse];exact bad
  rw [←evalReverse g0] at u
  obtain ⟨x,hx,y⟩ := intermediate_value_Icc (zero_le_one : (0:ℝ)≤1)
    G.reverse.continuous.continuousOn (show (0:ℝ)∈Set.Icc (G.reverse.eval 0) (G.reverse.eval 1)
      from ⟨v,u.le⟩)
  exact noRoot b c d hx.1 y

def IntegerPoly (P : Poly) : Prop := ∀ i, ∃ z : ℤ, P.coeff i=(z:ℝ)

theorem integralDivisor (H : Normalized A B) (div : G ∣ A*B) (one : G.coeff 0=1)
    (rat : RationalPoly G) : IntegerPoly G := by
  obtain ⟨Q,e⟩ := div
  have q0 := congrArg (fun P : Poly => P.coeff 0) e
  dsimp only at q0
  rw [mul_coeff_zero,mul_coeff_zero,H.a0,H.b0,one,one_mul,one_mul] at q0
  have b : Binary (G.reverse*Q.reverse) := by
    rw [←reverse_mul_of_domain,←e]
    exact (bit_reflect _ _).2 H.bits
  intro i
  have m := factor_integral (monic_reflect_unit G _ le_rfl one)
    (monic_reflect_unit Q _ le_rfl q0.symm) b (revAt G.natDegree i)
  change IsIntegral ℤ (G.reverse.coeff (revAt G.natDegree i)) at m
  rw [coeff_reverse,revAt_invol] at m
  exact rationalIntegral m (rat i)

end Green28R36
