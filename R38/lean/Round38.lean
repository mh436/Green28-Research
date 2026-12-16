import Wide38

noncomputable section
open Polynomial Green28 Green28R34
namespace Green28R38

def LinearBit (a x : ℝ) := ∃ w q r : ℤ, digit q ∧ x=(w:ℝ)-a*q+a^2*r

theorem round_box {d r : ℤ} {s b : ℝ} (hs : 0≤s) (ss : 2*s<1) (bb : 1<2*b)
    (low : 0≤(d:ℝ)+s+b*r) (high : (d:ℝ)+s+b*r≤1) : admissible d r := by
  have bp : 0<b := by linarith
  have up (i : ℤ) (h : 0<i) : (1:ℝ)≤i := by exact_mod_cast (show 1≤i by omega)
  have dn (i : ℤ) (h : i<0) : (i:ℝ)≤-1 := by exact_mod_cast (show i≤-1 by omega)
  rcases lt_trichotomy d 0 with hd|hd|hd
  · by_cases hr : 0<r
    · exact .inl (mul_neg_of_neg_of_pos hd hr)
    · have neg : (r:ℝ)≤0 := by exact_mod_cast (not_lt.mp hr)
      linarith [dn d hd,mul_nonpos_of_nonneg_of_nonpos bp.le neg]
  · subst d
    simp only [Int.cast_zero] at low high
    have h1 : 0≤r := by
      by_contra h
      linarith [mul_le_mul_of_nonneg_left (dn r (not_le.mp h)) bp.le]
    have h2 : r≤1 := by
      by_contra h
      have hr : (2:ℝ)≤r := by exact_mod_cast (show 2≤r by omega)
      linarith [mul_le_mul_of_nonneg_left hr bp.le]
    exact .inr ⟨.inl rfl,by unfold digit;omega,zero_mul _⟩
  · rcases lt_trichotomy r 0 with hr|hr|hr
    · exact .inl (mul_neg_of_pos_of_neg hd hr)
    · subst r
      simp only [Int.cast_zero,mul_zero] at high
      have hh : d≤1 := by exact_mod_cast (show (d:ℝ)≤1 by linarith)
      exact .inr ⟨.inr (by omega),.inl rfl,mul_zero _⟩
    · linarith [up d hd,mul_le_mul_of_nonneg_left (up r hr) bp.le]

theorem wide_of_linear {a x : ℝ} (pos : 0<a) (lt : a<1) (rel : a^3+a^2=1)
    (lo : 0≤x) (hi : x≤1) (bit : LinearBit a x) : Wide a x := by
  obtain ⟨w,q,r,hq,rep⟩ := bit
  have bb : 1<2*a^2 := by nlinarith [mul_pos (sq_pos_of_pos pos) (sub_pos.mpr lt)]
  have big : 1<2*a := by nlinarith
  have hs : 0≤(1-a)*(q:ℝ) ∧ 2*((1-a)*(q:ℝ))<1 := by
    rcases hq with rfl|rfl <;> norm_num
    constructor <;> linarith
  refine ⟨w,q,r,hq,round_box hs.1 hs.2 bb ?_ ?_,rep⟩
  · push_cast
    linarith
  · push_cast
    linarith

theorem mixed_linear {a x : ℝ} (set : x=0 ∨ x=1 ∨ x=1-a ∨ x=2*a^2-1 ∨
    x=a^2 ∨ x=1-a+a^2) : LinearBit a x := by
  rcases set with rfl|rfl|rfl|rfl|rfl|rfl
  · exact ⟨0,0,0,.inl rfl,by norm_num⟩
  · exact ⟨1,0,0,.inl rfl,by norm_num⟩
  · exact ⟨1,1,0,.inr rfl,by norm_num⟩
  · exact ⟨-1,0,2,.inl rfl,by norm_num;ring⟩
  · exact ⟨0,0,1,.inl rfl,by norm_num⟩
  · exact ⟨1,1,1,.inr rfl,by norm_num⟩

end Green28R38
