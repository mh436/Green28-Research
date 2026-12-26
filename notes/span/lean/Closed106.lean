import Ends106
import Solo106

noncomputable section
open Polynomial Finset G103.Poly G104
namespace G105
variable {U V R W F H A : ZP} {s t i j k n p q : ℕ}
variable {l b e : ℕ}

namespace Neg
variable {d : Bridge U V R W} (c : Neg d s t k l b e)
include c

theorem boundary (lt : k<b) (g : s=e+k) : False := by
  have h := c.facts
  have hv := c.f.c.ht
  have hs := c.f.c.hs
  have z := d.rev.frozen hv c.f.pos c.base.1 c.bt (.inr hs.at_s) hs.pos (by omega)
  have w := d.rev.frozen hv c.f.pos c.base.1 c.bt (.inl c.he) (by omega) (by omega)
  change d.h.B.coeff (t+s)=0 at z
  change d.h.B.coeff (t+e)=0 at w
  have rel := c.both (show s≤s by omega) (by omega)
  have q : R.coeff s=0 := by
    have a := c.f.agree s (by omega)
    rw [coeff_sub] at a
    have n : U.coeff s=0 := by
      apply (d.f.raw.hu s).resolve_right
      intro v
      linarith only [d.f.free v hs.pos,(d.f.b0 hs).2.2,d.f.raw.lt]
    omega
  have nh : 0<d.h.B.coeff (t+s-e) := by
    rw [show t+s-e=t+k by omega,c.bt];exact d.h.raw.pos
  have a := d.h.only c.base.2.2 (by omega : e≤t+s) nh (by
    intro j hj uj ne
    rcases lt_trichotomy j s with l1|l1|l1
    · have y := rel j l1
      rw [coeff_sub,coreAt] at y
      have b : j=0 ∨ j=k := by split_ifs at y <;> omega
      rcases b with x|x
      · rw [x,Nat.sub_zero,z];exact .inl rfl
      rw [x,show t+s-k=t+e by omega,w];exact .inl rfl
    · rw [l1,q] at uj;contradiction
    exact (d.h.below hv (by omega : t+s-j<t)).1)
  have lightOnly : (liftR W*d.h.B).coeff (t+s)=d.h.B.coeff s := by
    rw [congrArg liftR c.w,triple]
    simp only [liftR,Polynomial.map_add,Polynomial.map_pow,Polynomial.map_X,add_mul,coeff_add]
    rw [mul_comm (X^t),coeff_mul_X_pow',if_pos (by omega),Nat.add_sub_cancel_left,
      mul_comm (X^(t+l)),coeff_mul_X_pow',if_neg (by omega),add_zero,
      mul_comm (X^(t+(k+l))),coeff_mul_X_pow',if_neg (by omega),add_zero]
  have r := d.h.mass (t+s)
  rw [a,show t+s-e=t+k by omega,c.bt,lightOnly] at r
  rcases (d.h.below hv h.2.1).1 with r1|r1 <;> rcases d.h.bf (t+s) with r2|r2 <;>
    rw [r1,r2] at r <;> push_cast at r <;> linarith only [r,d.h.raw.pos,d.h.raw.lt,light _ d.h.raw.pos d.h.cubic]

theorem impossible : False := by
  have lt := lt_of_le_of_ne (le_of_not_gt c.small_b) c.same.symm
  exact c.boundary lt (le_antisymm (le_of_not_gt (c.big_b lt)) c.distance)
end Neg

theorem Bridge.three (d : Bridge U V R W) (hs : First s V) (ht : First t W)
    (st : s<t) (three : V.support.card=3) : False := by
  obtain ⟨k,l,f,eq⟩ := d.fork hs ht st three
  rcases eq with ⟨v,_⟩|⟨v,w⟩
  · exact d.notSolo f v
  obtain ⟨b,e,c⟩ := d.chooseNeg f v w
  exact c.impossible
end G105

namespace G106
open G105

theorem no_three {a : ℝ} {U V : ZP} {B : RP} (actual : Input a U V B)
    (degree : (minpoly ℚ a).natDegree=3) (three : V.support.card=3) : False := by
  obtain ⟨X,Y,R,W,s,t,⟨d⟩,hs,ht,st,e⟩ := orient actual degree
  exact d.three hs ht st (e.trans three)

theorem four_or_more {a : ℝ} {U V : ZP} {B : RP} (actual : Input a U V B)
    (degree : (minpoly ℚ a).natDegree=3) : 4≤V.support.card :=
  lt_of_le_of_ne (G105.minimum actual degree) (fun h => no_three actual degree h.symm)

end G106
#check G106.no_three
#print axioms G106.no_three
#check G106.four_or_more
#print axioms G106.four_or_more
