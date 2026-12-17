import Deviation41
import Eliminate41

noncomputable section
open Polynomial Finset Green28 Green28R29 Green28R34 Green28R38 Green28R39 Green28R40
namespace Green28R41

variable {a : ℝ} {A B : Poly} {u : Input a A B} {g : Shape u} {t : Row}

theorem jump (v : Live u) (g : Shape u) : Nonempty (Deviation u.b) :=
  dev v g (not_quiet v g)

theorem Deviation.start {b : Book t} (d : Deviation b) : 2≤b.p := by
  have := d.lo
  have := d.hi
  have := d.off
  omega

/-- A real counterexample has quadratic coordinates 0, 1 and 2.
    A deviation must hit the third coordinate before 4p. -/
theorem necessary (pos : 0<a) (lt : a<1)
    (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B)
    (bits : Binary (A*B)) (left : ∀ j, LeftSet a (A.coeff j))
    (few : (strictValues B).card≤3) (bad : ¬ (Binary A ∧ Binary B)) :
    ∃ u : Input a A B, ∃ g : Shape u, ∃ d : Deviation u.b, Live u ∧
      (u.b.L g.s).r=2 ∧ 2≤u.b.p ∧ g.s≤u.b.p+d.j ∧ g.s<4*u.b.p ∧
      (∀ i, (u.b.L i).r=0 ∨ (u.b.L i).r=1 ∨ (u.b.L i).r=2) ∧
      B.coeff (u.b.p+B.natTrailingDegree)=1-a ∧
      B.coeff (2*u.b.p+B.natTrailingDegree)=
        ((u.b.L (2*u.b.p)).w:ℝ)-a*(u.b.L (2*u.b.p)).q+a^2 ∧
      B.coeff (g.s+B.natTrailingDegree)=
        ((u.b.L g.s).w:ℝ)-a*(u.b.L g.s).q+2*a^2 := by
  obtain ⟨u,g,_⟩ := quadratic_escape pos lt ma mb ha hb bits left few bad
  have v := live u ha hb bits
  obtain ⟨d⟩ := jump v g
  have h := only_two v g
  have le : g.s≤u.b.p+d.j := by
    by_contra nh
    have ex := g.before _ (not_le.mp nh)
    rw [d.hit] at ex
    unfold digit at ex
    omega
  refine ⟨u,g,d,v,h,d.start,le,by have := d.hi;omega,?_,?_,?_,?_⟩
  · intro i
    have := labels g i
    omega
  · simp [u.right,u.b.first,WeightB,touch]
  · simp [u.right,WeightB,g.second]
  rw [u.right,WeightB,h]
  push_cast
  ring

theorem binary_first_step (pos : 0<a) (lt : a<1)
    (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B)
    (bits : Binary (A*B)) (left : ∀ j, LeftSet a (A.coeff j))
    (few : (strictValues B).card≤3)
    (first : A.coeff (1+A.natTrailingDegree)=a) : Binary A ∧ Binary B := by
  by_contra bad
  obtain ⟨u,_,_,_,_,p,_⟩ := necessary pos lt ma mb ha hb bits left few bad
  have z := u.b.quiet 1 (by omega)
  rw [u.b.v] at z
  rw [u.left,WeightA,z] at first
  rcases (uv u.b 1).1 with e|e <;> rw [e] at first <;> push_cast at first <;> linarith

end Green28R41
