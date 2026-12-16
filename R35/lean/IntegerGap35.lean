import Extra35

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R04 Green28R06 Green28R16 Green28R17
open Green28R21 Green28R27 Green28R29 Green28R30 Green28R32 FiniteDimensional
namespace Green28R35

variable {i j k l : ℕ} {v : ℚ}

/-- Distinct positive integer bases leave a gap larger than the exponent. -/
theorem integerGap {a b : ℤ} (pa : 1≤a) (lt : a<b) (hk : 2≤k) :
    a^k+(k:ℤ)<b^k := by
  induction k, hk using Nat.le_induction with
  | base =>
    norm_num
    nlinarith
  | succ k hk ih =>
    rw [pow_succ,pow_succ,Nat.cast_succ]
    have b2 : (2:ℤ)≤b := by omega
    have u := one_le_pow_of_one_le pa k
    have step := mul_lt_mul_of_pos_right ih (show 0<b by omega)
    nlinarith [mul_le_mul_of_nonneg_left (show a≤b by omega) (show 0≤a^k by omega),
      mul_le_mul_of_nonneg_left b2 (show (0:ℤ)≤k by omega)]

theorem ratioDecompose {z : ℤ} (pl : 0<l) (eq : (v:ℝ)^k=(z:ℝ)/l) :
    ∃ c : ℤ, 1≤c ∧ z=c*v.num^k ∧ (l:ℤ)=c*(v.den:ℤ)^k := by
  have gl : (0:ℤ)<l := by exact_mod_cast pl
  have rat : v^k = Rat.divInt z l := by
    rw [Rat.divInt_eq_div]
    exact_mod_cast eq
  obtain ⟨c,u,w⟩ := Rat.num_den_mk gl.ne' rat
  rw [Rat.num_pow] at u
  rw [Rat.den_pow,Nat.cast_pow] at w
  refine ⟨c,?_,u,w⟩
  by_contra! bad
  have h := mul_nonpos_of_nonpos_of_nonneg (show c≤0 by omega)
    (show (0:ℤ)≤(v.den:ℤ)^k by positivity)
  omega

theorem oneHit (pos : 0 < |(v:ℝ)|) (ne : |(v:ℝ)|≠1)
    (pl : 0<l) (pk : 2≤k) (hit : (v:ℝ)^k=((l:ℝ)-k)/l) : False := by
  obtain ⟨r,hr,g,w⟩ := ratioDecompose (z:=(l:ℤ)-k) pl (k:=k) (v:=v) (by push_cast; exact hit)
  have dn : 1≤(v.den:ℤ) := by exact_mod_cast v.den_pos
  have mn : 1≤|v.num| := by
    have nz : v≠0 := by intro e; simp [e] at pos
    have := Rat.num_ne_zero.mpr nz
    have := abs_pos.mpr this
    omega
  have nd : |v.num|≠(v.den:ℤ) := by
    intro same
    have cast : |(v.num:ℝ)|=(v.den:ℝ) := by exact_mod_cast same
    have pd : (0:ℝ)<v.den := by exact_mod_cast v.den_pos
    apply ne
    rw [Rat.cast_def,abs_div,abs_of_pos pd,cast,div_self pd.ne']
  have e : (k:ℤ) = r*((v.den:ℤ)^k-v.num^k) := by rw [mul_sub,←w,←g];ring
  have pn : 0 < (k:ℤ) := by omega
  have a : 0 < (v.den:ℤ)^k-v.num^k := by
    by_contra! ng
    have := mul_nonpos_of_nonneg_of_nonpos (by omega : 0≤r) ng
    omega
  have ge := le_mul_of_one_le_left a.le hr
  rcases lt_or_gt_of_ne nd with d|d
  · have s := integerGap mn d pk
    have w' := le_abs_self (v.num^k)
    rw [abs_pow] at w'
    omega
  have s := integerGap dn d pk
  have gap := mul_lt_mul_of_pos_left s (show 0<r by omega)
  rw [mul_add,←w] at gap
  have z : |(l:ℤ)-k|=r*|v.num|^k := by rw [g,abs_mul,abs_pow,abs_of_pos (by omega : 0<r)]
  have := le_mul_of_one_le_left pn.le hr
  rw [←z] at gap
  have := abs_le.mpr (show -((l:ℤ)+k) ≤ (l:ℤ)-k ∧ (l:ℤ)-k≤(l:ℤ)+k by omega)
  omega

theorem zeroHit (pl : 0<l) (pk : 0<k) (hit : (v:ℝ)^k=(k:ℝ)/l) :
    |(v:ℝ)| ≤ 1 := by
  obtain ⟨r,hr,g,_⟩ := ratioDecompose (z:=(k:ℤ)) pl (k:=k) (v:=v) (by push_cast; exact hit)
  have m : |v.num|≤1 := by
    by_contra! large
    have less : (k:ℤ) < |v.num|^k := by
      rcases (show 1≤k from pk).eq_or_lt with e|u
      · rw [←e,pow_one];exact_mod_cast large
      have s := integerGap (a:=1) le_rfl large (k:=k) u
      rw [one_pow] at s
      omega
    have b := congrArg abs g
    rw [abs_of_nonneg (by omega : (0:ℤ)≤k),abs_mul,abs_of_pos (by omega : 0<r),abs_pow] at b
    have := le_mul_of_one_le_left (show 0≤|v.num|^k by positivity) hr
    omega
  have d : 1≤(v.den:ℤ) := by exact_mod_cast v.den_pos
  have pd : (0:ℝ)<v.den := by exact_mod_cast v.den_pos
  rw [Rat.cast_def,abs_div,abs_of_pos pd,div_le_iff₀ pd,one_mul]
  exact_mod_cast le_trans m d

end Green28R35
