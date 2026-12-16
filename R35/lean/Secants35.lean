import Extra35

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R04 Green28R06 Green28R16 Green28R17
open Green28R21 Green28R27 Green28R29 Green28R30 Green28R32 FiniteDimensional
namespace Green28R35

variable {i j k : ℕ} {b δ v : ℝ}

/-- Successive differences of r^i minus an affine function are strictly increasing. -/
theorem noThreePositive (pos : 0<v) (ne : v≠1) (ij : i<j) (jk : j<k)
    (x : v^i = b+i*δ) (y : v^j = b+j*δ) (z : v^k = b+k*δ) : False := by
  let f (n : ℕ) := v^n-(b+n*δ)
  let m (n : ℕ) := f (n+1)-f n
  have inc : StrictMono m := by
    apply strictMono_nat_of_lt_succ
    intro n
    have g : 0<v^n*(v-1)^2 := mul_pos (pow_pos pos n) (sq_pos_of_ne_zero (sub_ne_zero.mpr ne))
    dsimp only [m,f]
    simp only [pow_succ,Nat.cast_add,Nat.cast_one]
    linarith only [g]
  have xi : f i=0 := sub_eq_zero.mpr x
  have yj : f j=0 := sub_eq_zero.mpr y
  have zk : f k=0 := sub_eq_zero.mpr z
  rcases le_or_gt (m j) 0 with left|right
  · have down (l : ℕ) (il : i<l) (lj : l≤j) : f l<f i := by
      induction l with
      | zero => omega
      | succ n ih =>
        have step : f (n+1)<f n := sub_neg.mp (lt_of_lt_of_le (inc (show n<j by omega)) left)
        rcases (show i≤n by omega).eq_or_lt with e|lt
        · rwa [e]
        exact lt_trans step (ih lt (by omega))
    exact (down j ij le_rfl).ne (yj.trans xi.symm)
  have up (l : ℕ) (jl : j<l) : f j<f l := by
    induction l with
    | zero => omega
    | succ n ih =>
      have step : f n<f (n+1) := sub_pos.mp (lt_of_lt_of_le right (inc.monotone (show j≤n by omega)))
      rcases (show j≤n by omega).eq_or_lt with e|lt
      · rwa [e]
      exact lt_trans (ih lt) step
  exact (up k jk).ne (yj.trans zk.symm)

/-- A positive and a negative contact constrain the entire remaining sign pattern. -/
theorem noThreeHits (pos : 0 < |v|) (ne : |v|≠1) (bit : b=0 ∨ b=1)
    (pi : 0<i) (ij : i<j) (jk : j<k)
    (x : v^i = b+i*δ) (y : v^j = b+j*δ) (z : v^k = b+k*δ) : False := by
  have ci : (0:ℝ)<i := by exact_mod_cast pi
  have cj : (i:ℝ)<j := by exact_mod_cast ij
  have ck : (j:ℝ)<k := by exact_mod_cast jk
  have positive (n : ℕ) (e : v^n=b+n*δ) (l : 0≤b+n*δ) : |v|^n=b+n*δ := by
    rw [←abs_pow,e,abs_of_nonneg l]
  have negative (n : ℕ) (e : v^n=b+n*δ) (l : b+n*δ≤0) : |v|^n= -b+n*(-δ) := by
    rw [←abs_pow,e,abs_of_nonpos l];ring
  rcases le_or_gt 0 δ with d|d
  · have nb : 0≤b := by rcases bit with e|e <;> linarith
    exact noThreePositive pos ne ij jk (positive _ x (by positivity))
      (positive _ y (by positivity)) (positive _ z (by positivity))
  have l := mul_neg_of_pos_of_neg ci d
  have u := mul_lt_mul_of_neg_right cj d
  have w := mul_lt_mul_of_neg_right ck d
  rcases le_or_gt (b+i*δ) 0 with neg|plus
  · exact noThreePositive pos ne ij jk (negative _ x neg)
      (negative _ y (by linarith)) (negative _ z (by linarith))
  have one := bit.resolve_left (by intro e; linarith)
  rcases le_or_gt 0 (b+j*δ) with p|p
  · exact noThreePositive pos ne pi ij (by rw [pow_zero,one]; simp)
      (positive _ x plus.le) (positive _ y p)
  have small : |v|≤1 := by
    by_contra! large
    have g := one_le_pow_of_one_le large.le i
    rw [positive _ x plus.le] at g
    linarith
  have mono := pow_le_pow_of_le_one pos.le small jk.le
  rw [negative _ y p.le,negative _ z (by linarith)] at mono
  linarith

end Green28R35
