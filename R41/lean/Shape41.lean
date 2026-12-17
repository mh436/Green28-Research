import Gaps41

noncomputable section
open Polynomial Finset Green28 Green28R29 Green28R34 Green28R38 Green28R39 Green28R40
namespace Green28R41

variable {a : ℝ} {A B : Poly} {u : Input a A B} {g : Shape u} {t : Row}

theorem before_three (v : Live u) (g : Shape u) (s : Quiet u.b)
    {i : ℕ} (h : i<3*u.b.p) :
    digit (u.b.L i).r ∧ digit (u.b.L i).w ∧
      ((u.b.L i).w=1 → ∃ j, Z (u.b.L j) ∧
        (i=j ∨ i=j+u.b.p ∨ i=j+2*u.b.p)) := by
  by_cases l : i<u.b.p
  · obtain ⟨r,q,w⟩ := before_p u.b l
    exact ⟨.inl r,w,fun e => ⟨i,⟨e,q,r⟩,.inl rfl⟩⟩
  by_cases lo : i<2*u.b.p
  · obtain ⟨x,hx,rfl⟩ : ∃ x, x<u.b.p ∧ i=x+u.b.p := ⟨i-u.b.p,by omega,by omega⟩
    obtain ⟨_,r,q,_,w⟩ := below_two s.1 hx
    refine ⟨.inl r,w,?_⟩
    intro e
    obtain ⟨r0,q0,w0⟩ := before_p u.b hx
    rcases w0 with z|o
    · exact ⟨_,⟨e,q.trans z,r⟩,.inl rfl⟩
    exact ⟨x,⟨o,q0,r0⟩,.inr (.inl rfl)⟩
  obtain ⟨x,hx,rfl⟩ : ∃ x, x<u.b.p ∧ i=x+2*u.b.p := ⟨i-2*u.b.p,by omega,by omega⟩
  obtain ⟨r0,q0,w0⟩ := before_p u.b hx
  obtain ⟨_,r1,q1,r,w1⟩ := below_two s.1 hx
  obtain ⟨_,q,_⟩ := read_two hx s.1 _ (show State u.b.b (mask u.b.p [1,(u.b.L (2*u.b.p)).v])
      (x+2*u.b.p) from fun i h => s.2 i (by omega))
  rw [s.2 _ h,zero_add] at q
  have spec := v.full g (x+2*u.b.p)
  have ex := g.exceptional
  have w2 := s.third.w2
  have ww : digit (u.b.L (x+2*u.b.p)).w := by unfold digit at *;omega
  refine ⟨by rw [r];exact w0,ww,?_⟩
  intro e
  rcases w0 with z|o
  · rw [z,mul_zero,add_zero] at q
    rcases w1 with z1|o1
    · exact ⟨_,⟨e,q.trans z1,r.trans z⟩,.inl rfl⟩
    exact ⟨x+u.b.p,⟨o1,q1.trans z,r1⟩,.inr (.inl (by omega))⟩
  exact ⟨x,⟨o,q0,r0⟩,.inr (.inr rfl)⟩

theorem third_or_later (v : Live u) (g : Shape u) (s : Quiet u.b) :
    3*u.b.p≤g.s := le_of_not_gt (fun e => g.exceptional (before_three v g s e).1)

theorem before_four (g : Shape u) (s : Quiet u.b) (eq : g.s=3*u.b.p)
    {i : ℕ} (h : i<4*u.b.p) :
    (u.b.L i).r=0 ∨
    (u.b.L i).r=1 ∧ (∃ j, Z (u.b.L j) ∧ i=j+2*u.b.p) ∨
    (u.b.L i).r=(u.b.L g.s).r ∧ (∃ j, Z (u.b.L j) ∧ i=j+3*u.b.p) := by
  by_cases lo : i<2*u.b.p
  · exact .inl ((u.b.r i).symm.trans (u.b.second.1 i lo))
  by_cases mid : i<3*u.b.p
  · obtain ⟨x,hx,rfl⟩ : ∃ x, x<u.b.p ∧ i=x+2*u.b.p := ⟨i-2*u.b.p,by omega,by omega⟩
    have r := (below_two s.1 hx).2.2.2.1
    obtain ⟨r0,q0,w0⟩ := before_p u.b hx
    rcases w0 with z|o
    · exact .inl (r.trans z)
    exact .inr (.inl ⟨r.trans o,x,⟨o,q0,r0⟩,rfl⟩)
  obtain ⟨x,hx,rfl⟩ : ∃ x, x<u.b.p ∧ i=x+3*u.b.p := ⟨i-3*u.b.p,by omega,by omega⟩
  obtain ⟨r0,q0,w0⟩ := before_p u.b hx
  obtain ⟨_,r1,q1,_,w1⟩ := below_two s.1 hx
  obtain ⟨_,_,r⟩ := read_two hx s.1 _ (show State u.b.b (mask u.b.p [1,(u.b.L (2*u.b.p)).v])
      (x+2*u.b.p) from fun i h => s.2 i (by omega))
  rw [s.2 _ (by omega),mul_zero,zero_add] at r
  rcases w0 with z|o
  · rw [z,mul_zero,add_zero] at r
    rcases w1 with z1|o1
    · exact .inl (r.trans z1)
    exact .inr (.inl ⟨r.trans o1,x+u.b.p,⟨o1,q1.trans z,r1⟩,by omega⟩)
  have w := (u.b.legal (x+u.b.p) (by omega)).touch r1 (q1.trans o)
  rw [o,mul_one,w] at r
  exact .inr (.inr ⟨by rw [eq,s.third.r3];omega,x,⟨o,q0,r0⟩,rfl⟩)

end Green28R41
