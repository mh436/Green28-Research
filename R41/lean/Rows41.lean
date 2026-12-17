import Real41

noncomputable section
open Polynomial Finset Green28 Green28R29 Green28R34 Green28R38 Green28R39 Green28R40
namespace Green28R41

variable {a : ℝ} {A B : Poly} {u : Input a A B} {g : Shape u} {t : Row}

def cw (t : Row) (x y : Letter) : ℤ := x.u*y.w - t.l*x.v*y.r
def sw (t : Row) (x y : Letter) : ℤ := x.u*(y.w-y.q)+x.v*(y.w-(t.m+t.l)*y.r)
def wr (b : Book t) (f : Row → Letter → Letter → ℤ) (z : ℕ×ℕ) : ℤ :=
  f t (b.L z.1) (b.L z.2)
def line (b : Book t) (f : Row → Letter → Letter → ℤ) (n : ℕ) :=
  ∑ z∈antidiagonal n, wr b f z

theorem real_row (u : Input a A B) (i : ℕ) : mass a u.b i=(line u.b cw i : ℝ) := by
  have h : mass a u.b i=(line u.b cw i : ℝ)+
      a*((u.b.b.V*u.b.b.D-u.b.b.U*u.b.b.Q).coeff i : ℝ)+
      a^2*((u.b.b.U*u.b.b.R-u.b.b.V*u.b.b.T).coeff i : ℝ) := by
    simp only [line,mass,coeff_sub,coeff_mul]
    push_cast
    simp only [mul_sum,←sum_sub_distrib,←sum_add_distrib]
    apply sum_congr rfl
    intro z _
    simp only [wr,cw,pair,WeightA,WeightB,u.b.u,u.b.v,u.b.data,u.b.tail,u.b.q,u.b.r,D,T]
    push_cast
    have r := u.rel
    unfold Cubic at r
    linear_combination ((u.b.L z.1).v:ℝ)*(u.b.L z.2).r*r
  simpa only [u.b.b.q,u.b.b.r,sub_self,coeff_zero,Int.cast_zero,mul_zero,add_zero] using h

theorem row_swap (b : Book t) (i : ℕ) : line b sw i=line b cw i := by
  have h : line b sw i=line b cw i+((b.b.V*b.b.D-b.b.U*b.b.Q).coeff i) := by
    simp only [line,coeff_sub,coeff_mul,←sum_sub_distrib,←sum_add_distrib]
    apply sum_congr rfl
    intro z _
    simp only [wr,sw,cw,b.v,b.u,b.data,b.q,D]
    ring
  simpa only [b.b.q,sub_self,coeff_zero,add_zero] using h

theorem Live.cap (v : Live u) (i : ℕ) : line u.b cw i ≤ 1 := by
  have h : mass a u.b i≤1 := by rcases v.row i with e|e <;> simp [e]
  rw [real_row] at h
  exact_mod_cast h

theorem Live.nn (v : Live u) (z : ℕ×ℕ) : 0≤pair a u.b z := by
  refine mul_nonneg ?_ (v.lo _)
  have ⟨x,y⟩ := uv u.b z.1
  unfold WeightA
  have h := u.pos
  rcases x with x|x <;> rcases y with y|y <;> rw [x,y] <;> positivity

theorem Live.hit (v : Live u) {j : ℕ} (h : 0<WeightB a (u.b.L j)) :
    line u.b cw (u.b.p+j)=1 := by
  have m : 0<pair a u.b (u.b.p,j) := by
    simpa [pair,u.b.first,touch,WeightA] using mul_pos u.pos h
  have le := single_le_sum (f:=pair a u.b) (fun x _ => v.nn x)
    (show (u.b.p,j)∈antidiagonal (u.b.p+j) from mem_antidiagonal.mpr rfl)
  have e := (v.row (u.b.p+j)).resolve_left (ne_of_gt (m.trans_le le))
  rw [real_row] at e
  exact_mod_cast e

theorem Live.no_uz (v : Live u) {i j n : ℕ} (e : i+j=u.b.p+n)
    (p : 0<WeightB a (u.b.L n)) (z : Z (u.b.L j)) : (u.b.L i).u=0 := by
  by_contra h
  have o := (uv u.b i).1.resolve_left h
  have ne : (i,j) ≠ (u.b.p,n) := by
    intro q
    have w : i=u.b.p := congrArg Prod.fst q
    rw [w,u.b.first] at o
    contradiction
  have sub : {(i,j),(u.b.p,n)} ⊆ antidiagonal (u.b.p+n) := by
    intro x hx
    simp only [mem_insert,mem_singleton] at hx
    rcases hx with rfl|rfl
    · exact mem_antidiagonal.mpr e
    exact mem_antidiagonal.mpr rfl
  have le := sum_le_sum_of_subset_of_nonneg (f:=pair a u.b) sub (fun x _ _ => v.nn x)
  rw [sum_insert (by simpa using ne),sum_singleton] at le
  change pair a u.b (i,j)+pair a u.b (u.b.p,n)≤mass a u.b (u.b.p+n) at le
  rw [real_row,v.hit p] at le
  have pos : 0<pair a u.b (u.b.p,n) := by
    simpa [pair,u.b.first,touch,WeightA] using mul_pos u.pos p
  have other : 1 ≤ pair a u.b (i,j) := by
    simp only [pair,WeightA,WeightB,o,z.1,z.2.1,z.2.2,Int.cast_one,Int.cast_zero,
      mul_zero,sub_zero,add_zero,mul_one]
    have h := u.pos
    rcases (uv u.b i).2 with b|b <;> rw [b] <;> push_cast <;> linarith
  push_cast at le
  linarith

end Green28R41
