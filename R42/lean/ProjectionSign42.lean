import AllCubic39

noncomputable section
namespace Green28R42

variable {a : ℝ} {u v b c k m L N r x y : ℤ}

/-- The constant coordinate at the third row requires at least one
    of the two earlier counts to be larger than one. -/
theorem third_max42 (hL : 1≤L) (hr : 2≤r) (hx : 0≤x) (hy : 0≤y)
    (cost : L*r-1 ≤ (u-1)*x+(b-1)*y) : 2 ≤ max u b := by
  by_contra bad
  have h₁ := le_max_left u b
  have h₂ := le_max_right u b
  have h₃ := mul_nonpos_of_nonpos_of_nonneg (show u-1≤0 by omega) hx
  have h₄ := mul_nonpos_of_nonpos_of_nonneg (show b-1≤0 by omega) hy
  have h₅ := mul_le_mul_of_nonneg_right hL (show 0≤r by omega)
  rw [one_mul] at h₅
  omega

/-- A division-free upper bound on the larger of the two counts. -/
theorem third_weight42 (pos : 0<a) (lt : a<1) (hv : 0≤v) (hc : 0≤c)
    (tpos : 0 < 1-(u:ℝ)*(1-a)-v*a-a*(1-a))
    (zpos : 0 < 1-(b:ℝ)*(1-a)-c*a-2*a*(1-a)) :
    ((max u b : ℤ) : ℝ) * (1-a) + a*(1-a) < 1 := by
  have vr : (0:ℝ)≤v := by exact_mod_cast hv
  have cr : (0:ℝ)≤c := by exact_mod_cast hc
  have prod := mul_pos pos (sub_pos.mpr lt)
  rcases le_total b u with h|h
  · rw [max_eq_left h]
    linarith only [tpos,mul_nonneg vr pos.le]
  · rw [max_eq_right h]
    linarith only [zpos,mul_nonneg cr pos.le,prod]

/-- These conclusions allow the projected product bound to be used. -/
theorem third_digits42 (pos : 0<a) (lt : a<1)
    (hu : 0≤u) (hv : 0≤v) (hb : 0≤b) (hc : 0≤c)
    (tpos : 0 < 1-(u:ℝ)*(1-a)-v*a-a*(1-a))
    (zpos : 0 < 1-(b:ℝ)*(1-a)-c*a-2*a*(1-a))
    (big : 2≤max u b) : 1<2*a ∧ v≤1 ∧ c=0 := by
  have hp := sub_pos.mpr lt
  have prod := mul_pos pos hp
  have ur : (0:ℝ)≤u := by exact_mod_cast hu
  have br : (0:ℝ)≤b := by exact_mod_cast hb
  have mr : (2:ℝ)≤(max u b : ℤ) := by exact_mod_cast big
  have bound := third_weight42 pos lt hv hc tpos zpos
  have half : 1<2*a := by
    linarith only [bound,prod,mul_le_mul_of_nonneg_right mr hp.le]
  refine ⟨half,?_,?_⟩
  · by_contra bad
    have vr : (2:ℝ)≤v := by exact_mod_cast (show 2≤v by omega)
    linarith only [tpos,half,prod,mul_nonneg ur hp.le,
      mul_le_mul_of_nonneg_right vr pos.le]
  · by_contra bad
    have cr : (1:ℝ)≤c := by exact_mod_cast (show 1≤c by omega)
    linarith only [zpos,mul_nonneg br hp.le,mul_le_mul_of_nonneg_right cr pos.le,
      mul_pos hp (sub_pos.mpr half)]

/-- Integer rounding at a row with r at least two. -/
theorem third_budget42 (big : 2≤max u b) (hv : 0≤v) (bit : v≤1) (uv : u*v=0)
    (hr : 2≤r) (hx : 0≤x) (hy : 0≤y) (cost : L*r-1 ≤ (u-1)*x+(b-1)*y)
    (cap : (1-v)*x+y ≤ N*r) : L ≤ (max u b-1)*N := by
  have h₁ := le_max_left u b
  have h₂ := le_max_right u b
  have ux : u-1 ≤ (max u b-1)*(1-v) := by
    rcases (show v=0 ∨ v=1 by omega) with e|e
    · rw [e,sub_zero,mul_one]
      omega
    · rw [e,mul_one] at uv
      rw [e,sub_self,mul_zero]
      omega
  have bybound : b-1 ≤ max u b-1 := by omega
  have paid : L*r-1 ≤ ((max u b-1)*N)*r := calc
    L*r-1 ≤ (u-1)*x+(b-1)*y := cost
    _ ≤ (max u b-1)*(1-v)*x+(max u b-1)*y :=
      add_le_add (mul_le_mul_of_nonneg_right ux hx) (mul_le_mul_of_nonneg_right bybound hy)
    _ = (max u b-1)*((1-v)*x+y) := by ring
    _ ≤ (max u b-1)*(N*r) := mul_le_mul_of_nonneg_left cap (by omega)
    _ = ((max u b-1)*N)*r := (mul_assoc _ _ _).symm
  by_contra bad
  have low : (max u b-1)*N+1 ≤ L := by omega
  have h := mul_le_mul_of_nonneg_right low (show 0≤r by omega)
  rw [add_mul,one_mul] at h
  omega

/-- Compare L(1-a) with N a² and use the cubic to eliminate L.
    N is the value of the cubic at one. -/
theorem third_k42 (pos : 0<a) (lt : a<1) (hN : 1≤N)
    (ndef : N=1+k+m-L) (rel : a^3+(k:ℝ)*a^2+m*a-L=0)
    (bound : ((max u b : ℤ) : ℝ)*(1-a)+a*(1-a)<1)
    (paid : L ≤ (max u b-1)*N) : N-1 ≤ k := by
  have np : (0:ℝ)<N := by exact_mod_cast (show 0<N by omega)
  have hp := sub_pos.mpr lt
  have cost : (L:ℝ) ≤ (((max u b : ℤ) : ℝ)-1)*N := by exact_mod_cast paid
  have cap : (((max u b : ℤ) : ℝ)-1)*(1-a) < a^2 := by linarith only [bound]
  have sharp : (L:ℝ)*(1-a) < (N:ℝ)*a^2 := calc
    (L:ℝ)*(1-a) ≤ ((((max u b : ℤ) : ℝ)-1)*N)*(1-a) :=
      mul_le_mul_of_nonneg_right cost hp.le
    _ = (N:ℝ)*((((max u b : ℤ) : ℝ)-1)*(1-a)) := by ring
    _ < (N:ℝ)*a^2 := mul_lt_mul_of_pos_left cap np
  have eq : (L:ℝ)*(1-a) = a*((N:ℝ)-(1+(k:ℝ)+a)*(1-a)) := by
    rw [ndef]
    push_cast
    linarith only [rel]
  have neg : (N:ℝ)-1-k-a < 0 := by
    by_contra bad
    have h := mul_nonneg (mul_pos pos hp).le (le_of_not_gt bad)
    linarith only [sharp,eq,h]
  have kr : (N:ℝ)-2<k := by linarith only [lt,neg]
  have ki : N-2<k := by exact_mod_cast kr
  omega

/-- The value of the real quadratic quotient at its vertex is positive. -/
theorem third_disc42 (pos : 0<a) (lt : a<1) (hk : 0≤k)
    (quot : ∀ s : ℝ, 0 < s^2+((k:ℝ)+a)*s+((m:ℝ)+k*a+a^2)) :
    (k-1)^2 < 4*(m+1) := by
  have kr : (0:ℝ)≤k := by exact_mod_cast hk
  have hp := sub_pos.mpr lt
  have vtx := quot (-((k:ℝ)+a)/2)
  have h : ((k:ℝ)-1)^2 < 4*((m:ℝ)+1) := by
    linarith only [vtx,mul_nonneg kr hp.le,mul_pos hp (show 0<1+a by linarith only [pos])]
  exact_mod_cast h

/-- Third-row interface. The second inequality is required only after
    the projected digits have been proved from the first inequality. -/
theorem projection_sign42 (pos : 0<a) (lt : a<1)
    (hu : 0≤u) (hv : 0≤v) (hb : 0≤b) (hc : 0≤c) (uv : u*v=0)
    (hL : 1≤L) (hN : 1≤N) (ndef : N=1+k+m-L)
    (rel : a^3+(k:ℝ)*a^2+m*a-L=0)
    (quot : ∀ s : ℝ, 0 < s^2+((k:ℝ)+a)*s+((m:ℝ)+k*a+a^2))
    (tpos : 0 < 1-(u:ℝ)*(1-a)-v*a-a*(1-a))
    (zpos : 0 < 1-(b:ℝ)*(1-a)-c*a-2*a*(1-a))
    (hr : 2≤r) (hx : 0≤x) (hy : 0≤y)
    (cost : L*r-1 ≤ (u-1)*x+(b-1)*y)
    (cap : v≤1 → c=0 → (1-v)*x+(1-c)*(y+1) ≤ 1+N*r) :
    v≤1 ∧ c=0 ∧ N-1≤k ∧ 0≤k ∧ (k-1)^2 < 4*(m+1) := by
  have big := third_max42 hL hr hx hy cost
  obtain ⟨_,bit,cz⟩ := third_digits42 pos lt hu hv hb hc tpos zpos big
  have row := cap bit cz
  rw [cz,sub_zero,one_mul] at row
  have paid := third_budget42 big hv bit uv hr hx hy cost
    (show (1-v)*x+y≤N*r by omega)
  have bound := third_weight42 pos lt hv hc tpos zpos
  have kl := third_k42 pos lt hN ndef rel bound paid
  have kn : 0≤k := by omega
  exact ⟨bit,cz,kl,kn,third_disc42 pos lt kn quot⟩

end Green28R42
