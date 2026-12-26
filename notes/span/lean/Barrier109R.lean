import TabM5K4R
import TabM7K6R
import TabM2K12R
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Topology.Instances.Real
noncomputable section
open G103 G103.Algebra G103.Algebra.Table109
namespace G109Audit

def Model (a : ℝ) (m k : ℕ) :=
  ∃ A : ArrayProof a m k ℕ, ∀ i ∈ A.T, 2*(A.D i).w a ≤ 3*(1+a^2)

theorem model_scale {a : ℝ} {m k t : ℕ} (large : 4≤k) (ht : 0<t)
    (x : Model a m k) : Model a (m*t) (k*t) := by
  obtain ⟨A,bds⟩ := x
  have h : (0:ℝ)<t := by exact_mod_cast ht
  have tk : 4≤k*t := large.trans (by simpa using Nat.mul_le_mul_left k ht)
  have rows (i : ℕ) (hi : i∈A.T) : (A.D i).Good a (decide (k*t≤3)) := by
    simpa [show ¬ k≤3 by omega,show ¬ k*t≤3 by omega] using A.rows i hi
  have tot : ∀ p ∈ exps, ∑ i ∈ A.T, A.f i p=A.H/(t:ℝ)^3 * mon (m*t:ℕ) (k*t:ℕ) p := by
    intro p hp
    have n : p.1+p.2≤3 := by
      simp only [exps,List.mem_cons,List.not_mem_nil,or_false] at hp
      rcases hp with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> decide
    rw [A.tot p hp]
    unfold mon
    rw [Nat.cast_mul,Nat.cast_mul,mul_pow,mul_pow]
    have z : (t:ℝ)^(3-(p.1+p.2))*t^(p.1+p.2)=(t:ℝ)^3 := by rw [←pow_add,Nat.sub_add_cancel n]
    field_simp
    rw [←z]
    ring
  exact ⟨⟨A.T,A.D,A.f,A.g,A.H/(t:ℝ)^3,div_pos A.positive (pow_pos h _),
    rows,A.col,tot,A.gram⟩,bds⟩

theorem models {a : ℝ} (ha : Root a) {t : ℕ} (ht : 0<t) :
    Model a (5*t) (4*t) ∧ Model a (7*t) (6*t) ∧ Model a (2*t) (12*t) :=
  ⟨model_scale (by decide) ht (M5K4.exists_array ha),
   model_scale (by decide) ht (M7K6.exists_array ha),
   model_scale (by decide) ht (M2K12.exists_array ha)⟩

theorem barrier : ∃ a : ℝ, 0<a ∧ a<1 ∧ a^3+a=1 ∧
    ∀ t : ℕ, 0<t → Model a (5*t) (4*t) ∧ Model a (7*t) (6*t) ∧ Model a (2*t) (12*t) := by
  let f := fun x : ℝ => x^3+x
  have hc : Continuous f := (continuous_id.pow 3).add continuous_id
  have hz : (1:ℝ) ∈ Set.Icc (f 0) (f 1) := by norm_num [f]
  obtain ⟨a,⟨lo,hi⟩,eq⟩ := intermediate_value_Icc zero_le_one hc.continuousOn hz
  change a^3+a=1 at eq
  have pos : 0<a := lo.lt_of_ne (by intro h;rw [←h] at eq;norm_num at eq)
  have lt : a<1 := hi.lt_of_ne (by intro h;rw [h] at eq;norm_num at eq)
  exact ⟨a,pos,lt,eq,fun t ht => models ⟨pos,eq⟩ ht⟩

end G109Audit
#print G103.Algebra.ArrayProof
set_option pp.funBinderTypes true in
#print G109Audit.Model
#check G109Audit.models
#print axioms G109Audit.models
#check G109Audit.barrier
#print axioms G109Audit.barrier
