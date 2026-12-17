import Axes41

noncomputable section
open Polynomial Finset Green28 Green28R29 Green28R34 Green28R38 Green28R39 Green28R40
namespace Green28R41

variable {a : ℝ} {A B : Poly} {u : Input a A B} {g : Shape u} {t : Row}

theorem read_four (v : Live u) (g : Shape u) (s : Quiet u.b) (eq : g.s=3*u.b.p) :
    (u.b.L (4*u.b.p)).w - u.t.l*((u.b.L g.s).r+(u.b.L (2*u.b.p)).v) ≤ 1 ∧
    (u.b.L (4*u.b.p)).w - (u.b.L (4*u.b.p)).q +
      (u.b.L g.s).w - (u.t.m+u.t.l)*(u.b.L g.s).r +
      (1-(u.t.m+u.t.l))*(u.b.L (2*u.b.p)).v + (u.b.L (3*u.b.p)).v ≤ 1 := by
  let p := u.b.p
  have hp : 0<p := u.b.hp
  let S : Finset (ℕ×ℕ) := {(0,4*p),(p,3*p),(2*p,2*p),(3*p,p)}
  have sub : S⊆antidiagonal (4*p) := by
    intro z hz
    simp only [S,mem_insert,mem_singleton] at hz
    rcases hz with rfl|rfl|rfl|rfl <;> rw [mem_antidiagonal] <;> dsimp <;> omega
  have rest (z : ℕ×ℕ) (h : z∈antidiagonal (4*p)) (n : z∉S) :
      0≤wr u.b cw z ∧ 0≤wr u.b sw z := by
    rcases z with ⟨i,j⟩
    have e : i+j=4*p := mem_antidiagonal.mp h
    simp only [S,mem_insert,mem_singleton,Prod.mk.injEq] at n
    exact away v g s eq e (show 0<i by omega) (show i≠p by omega) (show i≠2*p by omega)
  have c : ∑ z∈S, wr u.b cw z ≤ 1 :=
    (sum_le_sum_of_subset_of_nonneg sub (fun z h n => (rest z h n).1)).trans (v.cap _)
  have w : ∑ z∈S, wr u.b sw z ≤ 1 :=
    (sum_le_sum_of_subset_of_nonneg sub (fun z h n => (rest z h n).2)).trans
      ((row_swap u.b _).le.trans (v.cap _))
  have n1 : (0,4*p) ∉ ({(p,3*p),(2*p,2*p),(3*p,p)}:Finset (ℕ×ℕ)) := by
    simp only [mem_insert,mem_singleton,Prod.mk.injEq];omega
  have n2 : (p,3*p) ∉ ({(2*p,2*p),(3*p,p)}:Finset (ℕ×ℕ)) := by
    simp only [mem_insert,mem_singleton,Prod.mk.injEq];omega
  have n3 : (2*p,2*p) ∉ ({(3*p,p)}:Finset (ℕ×ℕ)) := by
    simp only [mem_singleton,Prod.mk.injEq];omega
  have ne : (u.b.L (3*u.b.p)).r≠0 := by rw [←eq];exact fun h => g.exceptional (.inl h)
  have u3 := (u.b.legal _ (show 0<3*u.b.p by have := u.b.hp;omega)).occupied (.inl ne)
  simp only [S,sum_insert n1,sum_insert n2,sum_insert n3,sum_singleton] at c w
  simp only [wr,cw,sw,p,u.b.first,u.b.start,s.third.r2,s.third.u2,s.third.w2,u3,
    origin,touch] at c w
  rw [eq]
  exact ⟨by linarith only [c],by linarith only [w]⟩

end Green28R41
