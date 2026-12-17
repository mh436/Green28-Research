import Gram38

noncomputable section
open Polynomial Finset Green28R34 Green28R38
namespace Green28R42

/-- The integral quadratic norm for a root of z² - Tz + b. -/
def norm42 (T b x y : ℤ) : ℤ :=
  x^2 + T*x*y + b*y^2

variable {T b : ℤ}

theorem integerNorm_pos (disc : T^2 < 4*b) {x y : ℤ} (h : ¬ (x=0 ∧ y=0)) :
    0 < norm42 T b x y := by
  by_cases hy : y=0
  · have hx : x ≠ 0 := fun hx => h ⟨hx,hy⟩
    simpa [norm42,hy,pow_two] using sq_pos_of_ne_zero hx
  have hp : 0 < (2*x+T*y)^2 + (4*b-T^2)*y^2 :=
    add_pos_of_nonneg_of_pos (sq_nonneg _) (mul_pos (sub_pos.mpr disc) (sq_pos_of_ne_zero hy))
  have eq : 4*norm42 T b x y = (2*x+T*y)^2 + (4*b-T^2)*y^2 := by
    unfold norm42
    ring
  rw [← eq] at hp
  omega

def normGap42 (T b x y u v : ℤ) : ℤ :=
  2*(norm42 T b x y * norm42 T b u v) -
    (2*(x*u) + T*(x*v + y*u) + (2*b)*(y*v))

theorem normGap42_bounds (disc : T^2 < 4*b) (x y u v : ℤ) :
    0 ≤ normGap42 T b x y u v ∧
      (normGap42 T b x y u v = 0 →
        (x=0 ∧ y=0) ∨ (u=0 ∧ v=0) ∨ (x=u ∧ y=v)) := by
  by_cases hx : x=0 ∧ y=0
  · simp [normGap42,norm42,hx.1,hx.2]
  by_cases hu : u=0 ∧ v=0
  · simp [normGap42,norm42,hu.1,hu.2]
  have hp := integerNorm_pos disc hx
  have hq := integerNorm_pos disc hu
  have nonneg : 0 ≤ norm42 T b x y * (norm42 T b u v - 1) +
      norm42 T b u v * (norm42 T b x y - 1) :=
    add_nonneg (mul_nonneg hp.le (by omega)) (mul_nonneg hq.le (by omega))
  have eq : normGap42 T b x y u v =
      norm42 T b x y * (norm42 T b u v - 1) +
      norm42 T b u v * (norm42 T b x y - 1) +
      norm42 T b (x-u) (y-v) := by
    unfold normGap42 norm42
    ring
  rw [eq]
  by_cases h : x=u ∧ y=v
  · have hzero : norm42 T b (x-u) (y-v) = 0 := by
      simp [norm42,h.1,h.2]
    rw [hzero,add_zero]
    exact ⟨nonneg, fun _ => Or.inr (Or.inr h)⟩
  have hn : ¬ (x-u=0 ∧ y-v=0) := by omega
  have ht := add_pos_of_nonneg_of_pos nonneg (integerNorm_pos disc hn)
  exact ⟨ht.le,fun hz => (ne_of_gt ht hz).elim⟩

variable {ι : Type*}

theorem sum_normGap42 (s : Finset ι) (x y : ι → ℤ) :
    (∑ i∈s, ∑ j∈s, normGap42 T b (x i) (y i) (x j) (y j)) =
    2*((∑ i∈s, norm42 T b (x i) (y i))^2 -
      norm42 T b (∑ i∈s, x i) (∑ i∈s, y i)) := by
  simp only [normGap42, Finset.sum_sub_distrib, Finset.sum_add_distrib,
    ← Finset.mul_sum, ← Finset.sum_mul]
  unfold norm42
  ring

/-- Equality of the squared total energy with the norm of the vector sum
    forces all nonzero integer vectors in the finite family to coincide. -/
theorem integerNorm_equal (disc : T^2 < 4*b) (s : Finset ι) (x y : ι → ℤ)
    (energy : (∑ i∈s, norm42 T b (x i) (y i))^2 =
      norm42 T b (∑ i∈s, x i) (∑ i∈s, y i)) {i j : ι} (hi : i∈s) (hj : j∈s) :
    (x i=0 ∧ y i=0) ∨ (x j=0 ∧ y j=0) ∨ (x i=x j ∧ y i=y j) := by
  let f := fun a c => normGap42 T b (x a) (y a) (x c) (y c)
  have hn : ∀ a c, 0 ≤ f a c :=
    fun a c => (normGap42_bounds disc (x a) (y a) (x c) (y c)).1
  have total : (∑ a∈s, ∑ c∈s, f a c) = 0 := by
    dsimp only [f]
    rw [sum_normGap42,energy,sub_self,mul_zero]
  have h1 : f i j ≤ ∑ c∈s, f i c :=
    single_le_sum (f:=fun c => f i c) (fun c _ => hn i c) hj
  have h2 : (∑ c∈s, f i c) ≤ ∑ a∈s, ∑ c∈s, f a c :=
    single_le_sum (f:=fun a => ∑ c∈s, f a c)
      (fun a _ => sum_nonneg fun c _ => hn a c) hi
  rw [total] at h2
  exact (normGap42_bounds disc (x i) (y i) (x j) (y j)).2
    (le_antisymm (h1.trans h2) (hn i j))

/-- The two energy identities use the expanded coordinates from the
    patch lemma. No nonzero witness for either column is required. -/
theorem integerNorm_columns (disc : T^2 < 4*b) (X Y : ZP) {m : ℕ}
    (hx : X.natDegree ≤ m) (hy : Y.natDegree ≤ m) {P : ZP}
    (energy : (∑ j∈range (m+1),
       ((X.coeff j)^2 + T*X.coeff j*Y.coeff j + b*(Y.coeff j)^2)) = P.eval 1)
    (mass : (X.eval 1)^2 + T*X.eval 1*Y.eval 1 + b*(Y.eval 1)^2 = (P.eval 1)^2)
    (i : ℕ) : C (Y.coeff i) * X = C (X.coeff i) * Y := by
  change (∑ j∈range (m+1), norm42 T b (X.coeff j) (Y.coeff j)) = P.eval 1 at energy
  change norm42 T b (X.eval 1) (Y.eval 1) = (P.eval 1)^2 at mass
  rw [int_mass X hx,int_mass Y hy] at mass
  have es : (∑ j∈range (m+1), norm42 T b (X.coeff j) (Y.coeff j))^2 =
      norm42 T b (∑ j∈range (m+1), X.coeff j) (∑ j∈range (m+1), Y.coeff j) := by
    rw [energy,mass]
  ext j
  rw [coeff_C_mul,coeff_C_mul]
  by_cases hi : i≤m
  · by_cases hj : j≤m
    · have q := integerNorm_equal disc (range (m+1)) X.coeff Y.coeff es
        (mem_range_succ_iff.mpr hi) (mem_range_succ_iff.mpr hj)
      rcases q with ⟨e,f⟩|⟨e,f⟩|⟨e,f⟩
      · simp [e,f]
      · simp [e,f]
      · rw [e,f,mul_comm]
    · have h : m<j := by omega
      rw [coeff_eq_zero_of_natDegree_lt (hx.trans_lt h),
        coeff_eq_zero_of_natDegree_lt (hy.trans_lt h),mul_zero,mul_zero]
  · have h : m<i := by omega
    rw [coeff_eq_zero_of_natDegree_lt (hx.trans_lt h),
      coeff_eq_zero_of_natDegree_lt (hy.trans_lt h),zero_mul,zero_mul]

end Green28R42
