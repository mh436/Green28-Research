import Real41

noncomputable section
open Polynomial Finset Green28 Green28R29 Green28R34 Green28R38 Green28R39 Green28R40
namespace Green28R41

variable {a : ℝ} {A B : Poly} {u : Input a A B} {g : Shape u} {t : Row}

theorem range_late (u : Input a A B) (k : u.t.k= -1) (l : u.t.l= -1) (m : u.t.m=2) :
    1/2<a ∧ a<3/5 := by
  have r := u.rel
  unfold Cubic at r
  rw [k,m,l] at r
  push_cast at r
  constructor
  · by_contra h
    have e := mul_nonneg (sub_nonneg.mpr (not_lt.mp h)) (u.nonreal (1/2)).le
    rw [k,m] at e
    push_cast at e
    linarith only [r,e]
  by_contra h
  have e := mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr (not_lt.mp h)) (u.nonreal (3/5)).le
  rw [k,m] at e
  push_cast at e
  linarith only [r,e]

theorem late_arith {h d y e f r : ℤ} (low : 1/2<a) (high : a<3/5) (pos : 0<(e:ℝ)-a*f+a^2*r)
    (ex : ¬digit r) (oh : 0≤h) (od : 0≤d) (oy : 0≤y) (og : 0≤y+r)
    (oc : e+y+h≤1) (ofe : f=r+d-h) :
    (e-2*r+f-2*f+r)*r+(f-r)*(f-r-1)≤0 := by
  have hp : 0<a := by linarith
  have ha : 0<1-a := by linarith
  have t : 0<a*(1-a) := mul_pos hp ha
  have h1 : a*(1-a)<1-a := by nlinarith [sq_pos_of_pos ha]
  have h2 : a*(1-a)<a := by nlinarith
  have p : 0≤(d:ℝ)*a := mul_nonneg (by exact_mod_cast od) hp.le
  have q : 0≤(h:ℝ)*(1-a) := mul_nonneg (by exact_mod_cast oh) ha.le
  have e1 : (e:ℝ)+y+h≤1 := by exact_mod_cast oc
  rw [ofe] at pos
  push_cast at pos
  have cap : (y:ℝ)+(h:ℝ)*(1-a)+(d:ℝ)*a+(r:ℝ)*(a*(1-a))<1 := by linarith only [e1,pos]
  unfold digit at ex
  by_cases neg : r<0
  · have y1 : y=1 := by
      by_contra n
      have y2 : (2:ℝ)≤y := by exact_mod_cast (show 2≤y by omega)
      have g : (0:ℝ)≤y+r := by exact_mod_cast og
      have s : 3/4≤1-a*(1-a) := by nlinarith [sq_nonneg (a-1/2)]
      linarith only [mul_nonneg g t.le,mul_le_mul y2 s (by norm_num) (by linarith),cap,p,q]
    have r1 : r= -1 := by omega
    rw [y1,r1] at cap
    rw [r1] at pos
    push_cast at cap pos
    have d0 : d=0 := by
      by_contra n
      have p' := mul_le_mul_of_nonneg_right (show (1:ℝ)≤d by exact_mod_cast (show 1≤d by omega)) hp.le
      linarith only [cap,p',q,h2]
    have h0 : h=0 := by
      by_contra n
      have q' := mul_le_mul_of_nonneg_right (show (1:ℝ)≤h by exact_mod_cast (show 1≤h by omega)) ha.le
      linarith only [cap,p,q',h1]
    rw [d0,h0] at pos
    push_cast at pos
    have es : -1<(e:ℝ) := by linarith only [pos,h1,hp]
    have _ei : (-1:ℤ)<e := by exact_mod_cast es
    have e0 : e=0 := by omega
    rw [e0,ofe,d0,h0,r1]
    decide
  have r2 : 2≤r := by omega
  have rr := mul_le_mul_of_nonneg_right (show (2:ℝ)≤r by exact_mod_cast r2) t.le
  have yp : (0:ℝ)≤y := by exact_mod_cast oy
  have d0 : d=0 := by
    by_contra n
    have p' := mul_le_mul_of_nonneg_right (show (1:ℝ)≤d by exact_mod_cast (show 1≤d by omega)) hp.le
    have h3 := mul_pos (show 0<2*a-1 by linarith) ha
    linarith only [h3,cap,rr,p',q,yp]
  have h0 : h≤1 := by
    by_contra n
    have q' := mul_le_mul_of_nonneg_right (show (2:ℝ)≤h by exact_mod_cast (show 2≤h by omega)) ha.le
    have h3 := mul_self_lt_mul_self hp.le high
    linarith only [h3,cap,rr,p,q',yp]
  rw [ofe,d0]
  have e0 : e≤1-h := by omega
  have e2 := mul_le_mul_of_nonneg_right e0 (show 0≤r by omega)
  rcases (show h=0 ∨ h=1 by omega) with h1|h1 <;> rw [h1] at e2 ⊢ <;> nlinarith only [e2,r2]

end Green28R41
