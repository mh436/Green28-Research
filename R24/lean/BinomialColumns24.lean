import ColumnRead24
import Mathlib.RingTheory.Polynomial.Pochhammer

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22
namespace Green28R24

def localEntry (I G : ℤ[X]) (a j l : ℕ) : ℤ:=((I-1)^l*G).coeff (j*a)

theorem column_entries {I K G : ℤ[X]} {a : ℕ} (shape : I=1+X^a*K) (pos : 0<a)
    (k0 : K.coeff 0= -1) (g0 : G.coeff 0=1) (j l : ℕ) :
    (j<l → localEntry I G a j l=0) ∧ localEntry I G a j j=(-1:ℤ)^j := by
  have form (n : ℕ) : (I-1)^n*G=X^(n*a)*(K^n*G):=by
    rw [shape,add_sub_cancel_left,mul_pow,Nat.mul_comm n a,pow_mul,mul_assoc]
  constructor
  · intro gt;have e:=Nat.mul_lt_mul_of_pos_right gt pos
    simp [localEntry,form,coeff_X_pow_mul',not_le_of_gt e]
  · simp [localEntry,form,coeff_X_pow_mul',mul_coeff_zero,show (K^j).coeff 0=K.coeff 0^j by
      change (constantCoeff : ℤ[X] →+* ℤ) (K^j)=_;rw [map_pow];rfl,k0,g0]

theorem column_sum {I G : ℤ[X]} {a j : ℕ} (trunc : ∀l,j<l → localEntry I G a j l=0) (k : ℕ) :
    (I^k*G).coeff (j*a)=∑l∈range (j+1),(k.choose l:ℤ)*localEntry I G a j l := by
  let f (l:ℕ):=(k.choose l:ℤ)*localEntry I G a j l
  have base : I^k*G=∑l∈range (k+1),C (k.choose l:ℤ)*((I-1)^l*G):=by
    have p:=add_pow (I-1) 1 k
    rw [sub_add_cancel] at p
    conv_lhs => rw [p,sum_mul]
    apply sum_congr rfl;intro l _
    rw [one_pow,mul_one,C_eq_natCast];ring
  rw [base,finset_sum_coeff]
  simp only [coeff_C_mul]
  change ∑l∈range (k+1),f l=∑l∈range (j+1),f l
  rcases le_total k j with kj|jk
  · apply sum_subset (range_mono (by omega))
    intro i _ ni
    have lt : k<i:=by simpa only [mem_range,not_lt] using ni
    simp [f,Nat.choose_eq_zero_of_lt lt]
  · symm;apply sum_subset (range_mono (by omega))
    intro i _ ni
    have lt : j<i:=by simpa only [mem_range,not_lt] using ni
    simp [f,trunc _ lt]

def binomialPoly (l : ℕ) : ℚ[X] := C ((l.factorial:ℚ)⁻¹)*descPochhammer ℚ l

theorem binomial_value (k l : ℕ) : (binomialPoly l).eval (k:ℚ)=(k.choose l:ℚ) := by
  rw [binomialPoly,eval_mul,eval_C,descPochhammer_eval_eq_descFactorial,Nat.descFactorial_eq_factorial_mul_choose,Nat.cast_mul]
  have ne : (l.factorial:ℚ)≠0:=by exact_mod_cast Nat.factorial_ne_zero l
  field_simp

def layerPoly (I G : ℤ[X]) (a j : ℕ) : ℚ[X] :=
  ∑l∈range (j+1),C (localEntry I G a j l:ℚ)*binomialPoly l

theorem layer_eval {I K G : ℤ[X]} {a : ℕ} (shape : I=1+X^a*K) (pos : 0<a)
    (k0 : K.coeff 0= -1) (g0 : G.coeff 0=1) (j k : ℕ) :
    (layerPoly I G a j).eval (k:ℚ)=((I^k*G).coeff (j*a):ℚ) := by
  rw [column_sum (fun l=> (column_entries shape pos k0 g0 j l).1),Int.cast_sum]
  simp only [layerPoly,eval_finset_sum,eval_mul,eval_C,binomial_value,Int.cast_mul,Int.cast_natCast]
  apply sum_congr rfl;intro l _;ring

theorem layer_degree {I K G : ℤ[X]} {a : ℕ} (shape : I=1+X^a*K) (pos : 0<a)
    (k0 : K.coeff 0= -1) (g0 : G.coeff 0=1) (j : ℕ) :
    (layerPoly I G a j).natDegree=j ∧ (layerPoly I G a j).coeff j=(-1:ℚ)^j / j.factorial := by
  have deg (l : ℕ) : (binomialPoly l).natDegree≤l:=by
    simpa [binomialPoly] using natDegree_C_mul_le ((l.factorial:ℚ)⁻¹) (descPochhammer ℚ l)
  have term (l : ℕ) : (C (localEntry I G a j l:ℚ)*binomialPoly l).natDegree≤l:=(natDegree_C_mul_le _ _).trans (deg l)
  have upper : (layerPoly I G a j).natDegree≤j:=by
    apply natDegree_le_iff_coeff_eq_zero.mpr
    intro d gt
    rw [layerPoly,finset_sum_coeff];apply sum_eq_zero;intro l hl
    have h:=mem_range.mp hl
    exact coeff_eq_zero_of_natDegree_lt ((term l).trans_lt (by omega))
  have lead : (layerPoly I G a j).coeff j=(-1:ℚ)^j / j.factorial:=by
    rw [layerPoly,sum_range_succ,coeff_add,finset_sum_coeff,
      sum_eq_zero (fun l hl=>coeff_eq_zero_of_natDegree_lt ((term l).trans_lt (mem_range.mp hl))),
      zero_add,coeff_C_mul,binomialPoly,coeff_C_mul,(column_entries shape pos k0 g0 j j).2]
    have lc:=(monic_descPochhammer ℚ j).coeff_natDegree
    rw [descPochhammer_natDegree] at lc
    push_cast
    rw [lc,mul_one,div_eq_mul_inv]
  have nz : (layerPoly I G a j).coeff j≠0:=by rw [lead];positivity
  exact ⟨le_antisymm upper (le_natDegree_of_ne_zero nz),lead⟩

end Green28R24
