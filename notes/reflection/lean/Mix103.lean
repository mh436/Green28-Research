import Balance103
import V103
namespace G103.Algebra

def mix (p q r s : ℤ) : List Lin :=
  [[p^3,3*p^2*q,3*p*q^2,q^3].map K.ofZ,
   [p^2*r,p^2*s+2*p*q*r, q^2*r+2*p*q*s,q^2*s].map K.ofZ,
   [p*r^2,q*r^2+2*p*r*s, p*s^2+2*q*r*s,q*s^2].map K.ofZ,
   [r^3,3*r^2*s,3*r*s^2,s^3].map K.ofZ]

theorem mix_eq (a x y : ℝ) (p q r s : ℤ) :
    act a (mix p q r s) (powers x y) = powers (p*x+q*y) (r*x+s*y) := by
  simp [act,mix,powers,lin,hd]
  repeat' first | apply And.intro | ring1

def negative (ds : Lin) (p q r s : ℤ) : Bool :=
  match linMap ds (mix p q r s) with
  | [a,b,c,d] => a.neg.ok && b.neg.ok && c.neg.ok && d.neg.pos
  | _ => false

variable {a : ℝ} {ds : Lin}
theorem negmix (h : Root a) {p q r s : ℤ} (pass : negative ds p q r s = true)
    (m k x y : ℝ) (hx : 0 ≤ x) (hy : 0 < y) (hm : m = p*x+q*y) (hk : k = r*x+s*y) :
    lin a ds (powers m k) < 0 := by
  rw [hm,hk,← mix_eq a,← lin_transform h]
  unfold negative at pass
  generalize linMap ds (mix p q r s) = U at pass ⊢
  split at pass
  · rename_i u v w t
    simp only [Bool.and_eq_true] at pass
    have e := K.cert h pass.1.1.1
    have f := K.cert h pass.1.1.2
    have g := K.cert h pass.1.2
    have j := K.certPos h pass.2
    simp only [K.v_neg,neg_pos,neg_nonneg] at e f g j
    simp only [powers,lin,add_zero]
    exact add_neg_of_nonpos_of_neg (mul_nonpos_of_nonpos_of_nonneg e (pow_nonneg hx _))
      (add_neg_of_nonpos_of_neg (mul_nonpos_of_nonpos_of_nonneg f (mul_nonneg (sq_nonneg x) hy.le))
      (add_neg_of_nonpos_of_neg (mul_nonpos_of_nonpos_of_nonneg g (mul_nonneg hx (sq_nonneg y)))
       (mul_neg_of_neg_of_pos j (pow_pos hy _))))
  · contradiction

def testAt (ds : Lin) (m k : ℤ) : Bool :=
  (lval ds [m^3,m^2*k,m*k^2,k^3]).neg.pos
theorem negAt (h : Root a) {m k : ℤ} (pass : testAt ds m k = true) :
    lin a ds (powers m k) < 0 := by
  unfold testAt at pass
  have c := K.certPos h pass
  rw [K.v_neg,lval_spec h,neg_pos] at c
  simpa [re,powers] using c

open G103.Data
theorem at22 : testAt vE3 2 2 = true := by rfl
theorem at23 : testAt vE2 2 3 = true := by rfl
theorem at33 : testAt vE3 3 3 = true := by rfl
theorem at43 : testAt vD4 4 3 = true := by rfl
theorem at53 : testAt vD4 5 3 = true := by rfl
theorem at63 : testAt vD6 6 3 = true := by rfl
theorem at73 : testAt vD6 7 3 = true := by rfl
theorem at83 : testAt vD6 8 3 = true := by rfl
theorem neg45 : negative vU4 5 4 3 3 = true := by rfl
theorem neg56 : negative vU5 6 5 3 3 = true := by rfl
theorem neg67 : negative vU6 7 6 3 3 = true := by rfl
theorem neg7plus : negative vU7 1 7 0 3 = true := by rfl
theorem neg9plus : negative vD9 1 9 0 3 = true := by rfl
end G103.Algebra
