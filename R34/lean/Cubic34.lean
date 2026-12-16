import RealLetters34
import Mathlib.Tactic.LinearCombination

noncomputable section
namespace Green28R34

def rootCheck (t : Row) : Bool :=
  decide (t.l ≠ 0 ∧ t.l.natAbs ≤ 3) &&
  ([-3,-2,-1,0,1,2,3] : List ℤ).all fun x => x^3 + t.k*x^2 + t.m*x + t.l != 0

variable {t : Row} {a : ℝ}

theorem noInteger (chk : rootCheck t = true) (x : ℤ) :
    x^3 + t.k*x^2 + t.m*x + t.l ≠ 0 := by
  intro he
  simp only [rootCheck,Bool.and_eq_true, decide_eq_true_eq] at chk
  have dvd : x ∣ t.l := ⟨-(x^2+t.k*x+t.m),by linarith only [he]⟩
  have bd := (Int.natAbs_le_of_dvd_ne_zero dvd chk.1.1).trans chk.1.2
  have hx : x ∈ ([-3,-2,-1,0,1,2,3] : List ℤ) := by
    simp only [List.mem_cons,List.not_mem_nil]
    omega
  have f := List.all_eq_true.mp chk.2 x hx
  simp [he] at f

/-- Denominator reduction, adapted from R18 IntegralQuadratic's private cubic argument. -/
theorem noRational (chk : rootCheck t = true) (q : ℚ) : ¬ Cubic t q := by
  intro h
  unfold Cubic at h
  have root : q^3 + (t.k:ℚ)*q^2 + t.m*q + t.l = 0 := by exact_mod_cast h
  let n := q.num
  let d := q.den
  have nd : (d:ℚ) ≠ 0 := by exact_mod_cast q.den_nz
  have rd : q * (d:ℚ) = n := (eq_div_iff nd).mp q.num_div_den.symm
  have scaled : (n:ℚ)^3 + (t.k:ℚ)*(n:ℚ)^2*d + (t.m:ℚ)*n*(d:ℚ)^2 + (t.l:ℚ)*(d:ℚ)^3 = 0 := by
    rw [←rd]
    linear_combination (d:ℚ)^3 * root
  have ie : n^3+t.k*n^2*(d:ℤ)+t.m*n*(d:ℤ)^2+t.l*(d:ℤ)^3=0 := by exact_mod_cast scaled
  have dd : (d:ℤ) ∣ n^3 := ⟨-(t.k*n^2+t.m*n*d+t.l*(d:ℤ)^2),by linarith only [ie]⟩
  have dn : d ∣ n.natAbs^3 := by
    simpa only [Int.natAbs_ofNat,Int.natAbs_pow] using Int.natAbs_dvd_natAbs.mpr dd
  have one : d=1 := Nat.eq_one_of_dvd_coprimes (q.reduced.pow_left 3) dn dvd_rfl
  exact noInteger chk n (by simpa [one] using ie)

theorem linearUnique (chk : rootCheck t = true) (rel : Cubic t a)
    {c b : ℚ} (e : (c:ℝ) + b*a = 0) : c=0 ∧ b=0 := by
  have bz : b=0 := by
    by_contra nz
    have rn : (b:ℝ) ≠ 0 := by exact_mod_cast nz
    have eq : a = ((-c/b:ℚ):ℝ) := by
      push_cast
      apply (eq_div_iff rn).2
      linarith only [e, mul_comm a (b:ℝ)]
    exact noRational chk _ (eq ▸ rel)
  rw [bz, Rat.cast_zero, zero_mul, add_zero] at e
  exact ⟨by exact_mod_cast e, bz⟩

theorem independent_of_check (chk : rootCheck t = true) (rel : Cubic t a) :
    Independent3 a := by
  intro x y z e
  by_cases hz : z = 0
  · have h : ((x:ℚ):ℝ) + ((y:ℚ):ℝ)*a = 0 := by
      rw [hz] at e
      push_cast at e ⊢
      linarith only [e,mul_comm a (y:ℝ)]
    exact ⟨by exact_mod_cast (linearUnique chk rel h).2, hz⟩
  have hzr : (z:ℝ) ≠ 0 := by exact_mod_cast hz
  let s : ℚ := -(y:ℚ)/z
  let n : ℚ := (x:ℚ)/z
  let r : ℚ := -t.k-s
  have sy : (s:ℝ)*z = -(y:ℝ) := by dsimp [s]; push_cast; exact div_mul_cancel₀ _ hzr
  have nx : (n:ℝ)*z = (x:ℝ) := by dsimp [n]; push_cast; exact div_mul_cancel₀ _ hzr
  have quad : a^2 = (s:ℝ)*a-n := by
    apply mul_right_cancel₀ hzr
    rw [sub_mul, mul_right_comm (s:ℝ) a,sy,nx]
    linarith only [e]
  have rem : (((t.l:ℚ)+r*n:ℚ):ℝ) + (((t.m:ℚ)-n-r*s:ℚ):ℝ)*a = 0 := by
    dsimp only [r]
    push_cast
    unfold Cubic at rel
    linear_combination rel - (a+(t.k:ℝ)+s) * quad
  obtain ⟨con,lin⟩ := linearUnique chk rel rem
  have eq : r^3+(t.k:ℚ)*r^2+(t.m:ℚ)*r+t.l = 0 := by
    have rr : (t.k:ℚ) = -r-s := by dsimp [r]; ring
    rw [rr, show (t.m:ℚ)=n+r*s by linarith only [lin],
      show (t.l:ℚ)= -r*n by linarith only [con]]
    ring
  exact False.elim (noRational chk r (by unfold Cubic; exact_mod_cast eq))

end Green28R34
