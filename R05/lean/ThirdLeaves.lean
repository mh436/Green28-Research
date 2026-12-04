import ThirdLayerCheck

namespace Green28R05

/-- Four diagonal equations used by the first degree-21-or-below certificate template. -/
theorem leaf_identification {a b c f g : ℝ} (hb : 0<b) (hg : g<1)
    (ab : a+b=1) (ac : a+c=1) (cf : c+f=1) (bg : b*g+f=1) : False := by
  have lt : b*g<b := by simpa only [mul_one] using mul_lt_mul_of_pos_left hg hb
  linarith

/-- Replaces a unit sum by a strictly smaller weighted sum at a second diagonal. -/
theorem leaf_contraction {a d c f : ℝ} (ha : 0<a) (hd : 0<d) (hc : c<1) (hf : f<1)
    (unit : a+d≤1) (other : a*f+c*d=1) : False := by
  have lt : a*f<a := by simpa only [mul_one] using mul_lt_mul_of_pos_left hf ha
  have le : c*d<d := by simpa only [one_mul] using mul_lt_mul_of_pos_right hc hd
  linarith

end Green28R05
