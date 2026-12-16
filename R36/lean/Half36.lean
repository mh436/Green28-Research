import Positive36

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R04 Green28R06 Green28R16 Green28R17
open Green28R21 Green28R27 Green28R29 Green28R30 Green28R32 Green28R35 FiniteDimensional
namespace Green28R36

variable {F S : Poly}

theorem onHalf (bits : Binary F) (one : F.coeff 0=1) {x : ℝ}
    (lo : -(1/2:ℝ)≤x) (hi : x≤0) : 0<F.eval x := by
  have bd : |x|≤(1/2:ℝ) := abs_le.mpr ⟨lo,by linarith⟩
  have term (n : ℕ) : -((1/2:ℝ)^n)≤F.coeff n*x^n := by
    rcases bits n with e|e
    · rw [e,zero_mul];exact neg_nonpos.mpr (by positivity)
    rw [e,one_mul]
    have hx : |x^n|≤(1/2:ℝ)^n := by
      rw [abs_pow]
      exact pow_le_pow_left (abs_nonneg x) bd n
    exact (abs_le.mp hx).1
  have aux (n : ℕ) : (1/2:ℝ)^n≤∑ i ∈ range (n+1), F.coeff i*x^i := by
    induction n with
    | zero => simp [one]
    | succ n ih =>
      have a := term (n+1)
      rw [pow_succ] at a
      rw [pow_succ,sum_range_succ]
      linarith only [a,ih]
  rw [eval_eq_sum_range]
  exact lt_of_lt_of_le (by positivity) (aux _)

theorem divTest (bits : Binary F) (one : F.coeff 0=1) (sd : S ∣ F) (s0 : S.coeff 0=1) :
    0<S.eval 1 ∧ 0<S.eval (-(1/2:ℝ)) := by
  have v : 0≤S.eval 0 := by rw [←coeff_zero_eq_eval_zero,s0];exact zero_le_one
  constructor
  · by_contra! bad
    obtain ⟨x,hx,y⟩ := intermediate_value_Icc' (zero_le_one : (0:ℝ)≤1)
      S.continuous.continuousOn (show (0:ℝ)∈Set.Icc (S.eval 1) (S.eval 0) from ⟨bad,v⟩)
    exact noRoot bits one sd hx.1 y
  by_contra! bad
  obtain ⟨x,hx,y⟩ := intermediate_value_Icc (show -(1/2:ℝ)≤0 by norm_num)
    S.continuous.continuousOn (show (0:ℝ)∈Set.Icc (S.eval (-(1/2:ℝ))) (S.eval 0) from ⟨bad,v⟩)
  have good := onHalf bits one hx.1 hx.2
  obtain ⟨T,eq⟩ := sd
  change S.eval x=0 at y
  rw [eq,eval_mul,y,zero_mul] at good
  exact lt_irrefl _ good

theorem quadraticRange (s0 : S.coeff 0=1) (mon : S.Monic) (two : S.natDegree=2)
    (test : 0<S.eval 1 ∧ 0<S.eval (-(1/2:ℝ))) :
    -2<S.coeff 1 ∧ S.coeff 1<3 := by
  have lead := mon.coeff_natDegree
  rw [two] at lead
  have val (x : ℝ) : S.eval x=1+S.coeff 1*x+x^2 := by
    rw [eval_eq_sum_range,two,sum_range_succ,sum_range_succ,sum_range_succ]
    simp [s0,lead]
  rw [val,val] at test
  constructor <;> linarith [test.1,test.2]

end Green28R36
