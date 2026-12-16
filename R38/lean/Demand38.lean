import Masks38

noncomputable section
open Polynomial Green28R34
namespace Green28R38

/-- Bounds on one fiber, found using the list of rows and proved directly
    from the three integer coordinates. No length parameter. -/
theorem five_scalar {x b c d y f g h : ℤ}
    (nx : 0≤x) (nb : 0≤b) (nc : 0≤c) (_nd : 0≤d)
    (_ny : 0≤y) (nf : 0≤f) (_ng : 0≤g) (nh : 0≤h)
    (m : x+(b+d)-c+(g+g+h) ≤ 1)
    (q : b+d = y+(f+h)-g) (r : c+c+d = f+h+(g+g+h)) :
    x+y+(d+h) ≤ 1 ∧ 2*y+3*h ≤ (b+f)+(b+f)+(c+g) := by
  omega

theorem four_scalar {x b c d y f g h : ℤ}
    (nx : 0≤x) (nb : 0≤b) (nc : 0≤c) (_nd : 0≤d)
    (_ny : 0≤y) (nf : 0≤f) (_ng : 0≤g) (nh : 0≤h)
    (m : x+b-c+(g+g+h) ≤ 1)
    (q : b = y+f-g) (r : c+c+d = f+(g+g+h)) :
    x+y ≤ 1 ∧ 2*y ≤ (b+f)+(b+f)+(c+g) := by
  omega

theorem demands5 (d : Frame true) (n : ℕ) :
    ((d.U+d.V)*(d.Y+d.K)).coeff n ≤ 1 ∧
    2*(d.V*d.Y).coeff n+3*(d.V*d.K).coeff n ≤
      ((d.U+d.V)*(d.H+d.H+d.J)).coeff n := by
  have m := d.bound n
  have q := congrArg (fun a : ZP => a.coeff n) d.eqQ
  have r := congrArg (fun a : ZP => a.coeff n) d.eqR
  simp only [mid,if_true,add_mul,mul_add,mul_sub,coeff_add,coeff_sub] at m q r ⊢
  exact five_scalar (d.u.mul d.y n) (d.u.mul d.h n) (d.u.mul d.j n) (d.u.mul d.k n)
    (d.v.mul d.y n) (d.v.mul d.h n) (d.v.mul d.j n) (d.v.mul d.k n) m q r

theorem demands4 (d : Frame false) (n : ℕ) :
    ((d.U+d.V)*d.Y).coeff n ≤ 1 ∧
    2*(d.V*d.Y).coeff n ≤ ((d.U+d.V)*(d.H+d.H+d.J)).coeff n := by
  have m := d.bound n
  have q := congrArg (fun a : ZP => a.coeff n) d.eqQ
  have r := congrArg (fun a : ZP => a.coeff n) d.eqR
  simp only [mid,Bool.false_eq_true,if_false,add_mul,mul_add,mul_sub,coeff_add,coeff_sub] at m q r ⊢
  exact four_scalar (d.u.mul d.y n) (d.u.mul d.h n) (d.u.mul d.j n) (d.u.mul d.k n)
    (d.v.mul d.y n) (d.v.mul d.h n) (d.v.mul d.j n) (d.v.mul d.k n) m q r

theorem count5 (d : Frame true) :
    2*d.Y.eval 1+3*d.K.eval 1 ≤ 2*d.H.eval 1+d.J.eval 1 := by
  have key := budget (d.u.add d.v) (d.y.add d.k) ((d.h.add d.h).add d.j)
    (fun n=>(demands5 d n).1) d.p
  have bound : (d.Y+d.Y+(d.K+d.K+d.K)).eval 1 ≤ (d.H+d.H+d.J).eval 1 := by
    apply le_trans _ key
    rw [total]
    have sub : (d.Y+d.Y+(d.K+d.K+d.K)).support ⊆ (d.Y+d.K).support := by
      intro j hj
      simp only [mem_support_iff,coeff_add] at hj ⊢
      have := d.y j
      have := d.k j
      omega
    rw [Finset.sum_subset sub]
    · apply Finset.sum_le_sum
      intro j _
      have a := d.v.cell d.y d.p j
      have b := d.v.cell d.k d.p j
      rw [d.vp,one_mul] at a b
      simp only [coeff_add]
      have := (demands5 d (d.p+j)).2
      omega
    · intro j _ hj
      simp only [mem_support_iff,not_not] at hj
      exact hj
  simp only [eval_add] at bound
  omega

theorem count4 (d : Frame false) : 2*d.Y.eval 1 ≤ 2*d.H.eval 1+d.J.eval 1 := by
  have key := budget (d.u.add d.v) d.y ((d.h.add d.h).add d.j)
    (fun n=>(demands4 d n).1) d.p
  have bound : d.Y.eval 1 + d.Y.eval 1 ≤ (d.H+d.H+d.J).eval 1 := by
    apply le_trans _ key
    rw [total,←Finset.sum_add_distrib]
    apply Finset.sum_le_sum
    intro j _
    have a := d.v.cell d.y d.p j
    rw [d.vp,one_mul] at a
    have := (demands4 d (d.p+j)).2
    omega
  simp only [eval_add] at bound
  omega

end Green28R38
