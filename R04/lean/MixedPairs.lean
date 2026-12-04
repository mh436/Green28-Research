import BandFrame

noncomputable section
open Polynomial Green28 Green28R03

namespace Green28R04

/-- The three disjoint types of non-rectangular positive pairs in the original low window. -/
theorem low_extra_pairs {A B : Poly} {g h p s q : ℕ} (c : BandFrame A B g h p)
    (shape : BandGeometry A B g h p s q) (gp : 0<g) (i j : ℕ)
    (ai : A.coeff i≠0) (bj : B.coeff j≠0) :
    (i+j≤g+h ∧ ¬(i≤p ∧ j≤q)) ↔
    (g+p≤i ∧ j≤q ∧ p+(i-(g+p))+j≤h) ∨
    (i≤p ∧ g+q≤j ∧ q+i+(j-(g+q))≤h) ∨
    (g+p≤i ∧ g+q≤j ∧ g+p+q+(i-(g+p))+(j-(g+q))≤h) := by
  have la := shape.aBand i ai
  have lb := shape.bBand j bj
  have bound := shape.budget
  have da := c.da
  omega

/-- The two disjoint types outside the original upper rectangle.
The reverse-prefix rectangle can have a different short-factor cutoff. -/
theorem high_extra_pairs {A B : Poly} {g h p s q : ℕ} (c : BandFrame A B g h p)
    (shape : BandGeometry A B g h p s q) (gp : 0<g) (i j : ℕ)
    (ai : A.coeff i≠0) (bj : B.coeff j≠0) :
    (4*g+h≤i+j ∧ ¬(3*g+h≤i ∧ g+q≤j)) ↔
    (i≤s ∧ p+q+(s-i)+(B.natDegree-j)≤h) ∨
    (3*g+h≤i ∧ j≤q ∧ g+(A.natDegree-i)+(q-j)≤p+q) := by
  have la := shape.aBand i ai
  have lb := shape.bBand j bj
  have lim := shape.budget
  have sq := shape.sq
  have da := c.da
  have db := c.db
  have am := le_natDegree_of_ne_zero ai
  have bm := le_natDegree_of_ne_zero bj
  omega

end Green28R04
