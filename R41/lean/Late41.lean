import Arithmetic41
import Four41
import Gram41

noncomputable section
open Polynomial Finset Green28 Green28R29 Green28R34 Green28R38 Green28R39 Green28R40
namespace Green28R41

variable {a : ℝ} {A B : Poly} {u : Input a A B} {g : Shape u} {t : Row}

def quad (t : Row) (x y : Letter) : ℤ := x.u*y.r-x.v*(y.q+t.k*y.r)
def numU (_t : Row) (x y : Letter) : ℤ := x.u*y.r
def numH (_t : Row) (x y : Letter) : ℤ := x.u*(y.q-y.r)+x.v*y.r
def numA (_t : Row) (x y : Letter) : ℤ := x.v*(y.w-y.q)
def base (b : Book t) (f : Row → Letter → Letter → ℤ) (n : ℕ) :=
  ∑ z∈(antidiagonal n).erase (0,n), wr b f z

theorem split_row (b : Book t) (f : Row → Letter → Letter → ℤ) (n : ℕ) :
    base b f n+f t origin (b.L n)=line b f n := by
  have h := sum_erase_add (antidiagonal n) (wr b f)
    (show (0,n)∈antidiagonal n from mem_antidiagonal.mpr (zero_add _))
  simpa only [base,line,wr,b.start] using h

theorem quad_zero (b : Book t) (n : ℕ) : line b quad n=0 := by
  have h : line b quad n=(b.b.U*b.b.R-b.b.V*b.b.T).coeff n := by
    simp only [line,wr,quad,coeff_sub,coeff_mul,←sum_sub_distrib,b.u,b.r,b.v,b.tail,T]
  rw [h,b.b.r,sub_self,coeff_zero]

theorem late_params (v : Live u) (g : Shape u) (s : Quiet u.b) (lt : 3*u.b.p<g.s) :
    u.t.l= -1 ∧ u.t.k= -1 ∧ u.t.m=2 ∧ (u.b.L (2*u.b.p)).q=1 := by
  have h := g.before _ lt
  have d := s.third
  have ⟨_,e⟩ := uv u.b (2*u.b.p)
  have ⟨_,c⟩ := uv u.b (3*u.b.p)
  have z := read_three v g s
  have spec := v.full g (3*u.b.p)
  have x := g.exceptional
  have l := u.neg
  have r := d.r3
  have q := d.q3
  have w := d.w2
  have q2 := d.q2
  have b := u.bound
  unfold digit at *
  omega

theorem late_counts (v : Live u) (g : Shape u) (s : Quiet u.b) (lt : 3*u.b.p<g.s) :
    ∃ h d y : ℤ, 0≤h ∧ 0≤d ∧ 0≤y ∧ 0≤y+(u.b.L g.s).r ∧
      (u.b.L g.s).w+y+h≤1 ∧ (u.b.L g.s).q=(u.b.L g.s).r+d-h := by
  obtain ⟨l,k,m,q⟩ := late_params v g s lt
  have parts (z : ℕ×ℕ) (h : z∈(antidiagonal g.s).erase (0,g.s)) :
      0≤wr u.b numH z ∧ 0≤wr u.b numA z ∧ 0≤wr u.b numU z ∧
      wr u.b quad z ≤ wr u.b numU z ∧ wr u.b numU z + wr u.b numH z ≤ wr u.b cw z := by
    rcases z with ⟨i,j⟩
    obtain ⟨ne,h⟩ := mem_erase.mp h
    have eq : i+j=g.s := mem_antidiagonal.mp h
    simp only [ne_eq,Prod.mk.injEq] at ne
    have lt : j<g.s := by omega
    have ⟨b,c⟩ := uv u.b i
    have spec := v.full g j
    have x := g.exceptional
    have y := g.before _ lt
    have w := s.third.w2
    have ord : 0≤(u.b.L j).r ∧ (u.b.L j).r≤(u.b.L j).q ∧ (u.b.L j).q≤(u.b.L j).w :=
      by unfold digit at *;omega
    simp only [wr,numU,numH,numA,cw,quad,l,k]
    rcases b with b|b <;> rcases c with c|c <;> rw [b,c] <;> ring_nf <;> omega
  have cq := split_row u.b quad g.s
  have cc := split_row u.b cw g.s
  have cs := split_row u.b sw g.s
  rw [row_swap] at cs
  rw [quad_zero] at cq
  simp only [quad,sw,cw,origin,one_mul,zero_mul,mul_zero,add_zero,sub_zero] at cc cs cq
  have le := sum_le_sum fun z h => (parts z h).2.2.2.1
  have le' := sum_le_sum fun z h => (parts z h).2.2.2.2
  rw [sum_add_distrib] at le'
  have e : base u.b cw g.s - base u.b sw g.s - base u.b quad g.s =
      base u.b numH g.s-base u.b numA g.s := by
    simp only [base,←sum_sub_distrib,←sum_add_distrib]
    apply sum_congr rfl
    intro z _
    simp only [wr,cw,sw,quad,numH,numA,l,k,m]
    ring
  refine ⟨base u.b numH g.s,base u.b numA g.s,base u.b numU g.s,
    sum_nonneg (fun z h => (parts z h).1), sum_nonneg (fun z h => (parts z h).2.1),
    sum_nonneg (fun z h => (parts z h).2.2.1),?_,?_,?_⟩
  · unfold base at *
    omega
  · have := v.cap g.s
    unfold base at *
    omega
  omega

end Green28R41
