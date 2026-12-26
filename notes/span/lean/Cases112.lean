import Ordered112
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112
variable {U V W : ZP} {s t : ℕ} {a : ℝ} {B : RP}

def Config (U V : ZP) (s t : ℕ) : Prop :=
  U.natDegree≤4*max s t+4 ∧
   (Ordered U V (reflect U.natDegree V) s t ∨
    Ordered U (reflect U.natDegree V) V t s)

theorem poly (c : Input a U V B) (deg : (minpoly ℚ a).natDegree=3)
    (hs : First s V) (ht : First t (reflect U.natDegree V))
    (four : V.support.card=4) (five : U.support.card=5)
    (bad : ¬ Bounds U.natDegree (V.natDegree-s) (min s t) (max s t)) :
    Config U V s t := by
  obtain ⟨ne,rel,_⟩ := G106Audit.marker c deg hs ht
  have de := gapTop c.hv c.nv c.dv.le ht
  have s0 := hs.pos
  have t0 := ht.pos
  constructor
  · by_contra! h
    exact bad ⟨by omega,by omega,rel,by omega,by omega,by omega⟩
  obtain ⟨_,_,_,W,ok,⟨b⟩,_⟩ := candidates c deg hs ht bad
  rcases lt_or_gt_of_ne ne with a|a
  · have hw := (reflectedFour b hs ok.first a four).1
    rw [←hw]
    exact .inl (ordered b hs ok.first a (by omega) five four)
  have hw := (reflectedFour b.rev ok.first hs a (b.size.trans four)).1
  have z := congrArg (reflect U.natDegree) hw
  rw [twice] at z
  rw [z]
  exact .inr (ordered b.rev ok.first hs a (by omega) five (b.size.trans four))
end G112
#print G112.Config
#check G112.poly
#print axioms G112.poly
