import Lit103
import Independent103

namespace G103.Algebra
structure Col where
  z : ℤ
  u : ℤ
  v : ℤ
  s : ℤ
  t : ℤ
  r : ℤ
  l : ℤ
  k : ℤ
  o : ℤ
  j : ℤ
namespace Col
def c (d : Col) := d.z+d.s+d.l
def h (d : Col) := d.z+d.r+d.j
def A (d : Col) := d.u+d.v+d.s+d.t+d.r
def P (d : Col) := d.s+d.t+d.l+d.k+d.o
noncomputable def y (d : Col) (a : ℝ) := (d.u:ℝ)-a*d.s+(1+a^2)*d.l
noncomputable def w (d : Col) (a : ℝ) := (d.v:ℝ)-a*d.t+(1+a^2)*d.k
noncomputable def η (d : Col) (a : ℝ) := (d.v:ℝ)-a*d.r+(1+a^2)*d.j
noncomputable def ω (d : Col) (a : ℝ) := (d.u:ℝ)-a*d.t+(1+a^2)*d.o
noncomputable def vec (d : Col) : List ℝ :=
  [d.z,d.u,d.v,d.s,d.t,d.r,d.l,d.k,d.o,d.j]
structure Good (a : ℝ) (cap : Bool) (d : Col) : Prop where
  Cbit : d.c=0 ∨ d.c=1
  Hbit : d.h=0 ∨ d.h=1
  Ylow : 0 ≤ d.y a
  Yhigh : d.y a ≤ (1+a^2)*d.c
  Wlow : 0 ≤ d.w a
  Whigh : cap = true → 2*d.w a ≤ 3*(1+a^2)
end Col

local notation "Z" => K.zero
local notation "I" => K.one
local notation "B" => K.inv
local notation "R" => K.root.neg
def project : List Lin :=
  [[I,Z,Z,Z,Z,Z,Z,Z,Z,Z,Z],
   [Z,I,Z,Z,I,Z,Z,I,Z,Z,Z],
   [Z,I,Z,Z,Z,Z,I,Z,Z,Z,I],
   [Z,Z,I,I,I,I,I,Z,Z,Z,Z],
   [Z,Z,Z,Z,I,I,Z,I,I,I,Z],
   [Z,Z,I,Z,R,Z,Z,B,Z,Z,Z],
   [Z,Z,Z,I,Z,R,Z,Z,B,Z,Z],
   [Z,Z,Z,I,Z,Z,R,Z,Z,Z,B],
   [Z,Z,I,Z,Z,R,Z,Z,Z,B,Z]]

variable {a : ℝ} {cap : Bool} {M : Q}
theorem project_spec (a : ℝ) (d : Col) :
    act a project (1::d.vec) =
      [(1:ℝ),(d.c:ℝ),d.h,d.A,d.P,d.y a,d.w a,d.η a,d.ω a] := by
  simp [act,project,Col.vec,lin,hd,Col.c,Col.h,Col.A,Col.P,Col.y,Col.w,Col.η,Col.ω]
  repeat' first | apply And.intro | ring1

def Pass (a : ℝ) (cap : Bool) (M : Q) : Prop :=
  ∀ d : Col, d.Good a cap → 0 ≤ qeval a (pull M project) (1::d.vec)

theorem pass {n r s p i j l : ℕ} (ha : Root a)
    (gap0 : gapTest cap n r M 0 = true) (gap1 : gapTest cap n s M 1 = true)
    (lit0 : litTest cap p i l M 0 = true) (lit1 : litTest cap p j l M 1 = true) :
    Pass a cap M := by
  intro d g
  rw [pull_eval ha,project_spec]
  have yhi := g.Yhigh
  rcases g.Cbit with C|C
  · rw [C,Int.cast_zero,mul_zero] at yhi
    have y0 := le_antisymm yhi g.Ylow
    have rel : ((d.u+d.l:ℤ):ℝ)+(-d.s:ℤ)*a+d.l*a^2=0 := by
      push_cast;unfold Col.y at y0;linarith only [y0]
    obtain ⟨ul,ms,el⟩ := independent3 ha rel
    have es : d.s=0 := by omega
    have eu : d.u=0 := by omega
    have ez : d.z=0 := by unfold Col.c at C;omega
    have eη : d.η a = (d.v:ℝ)-(a+(1+a^2))*((d.A:ℝ)-d.v-d.t)+(1+a^2)*d.h := by
      simp [Col.η,Col.h,Col.A,eu,ez,es];ring
    have eω : d.ω a = -a*d.t+(1+a^2)*((d.P:ℝ)-d.t-d.k) := by
      simp [Col.ω,Col.P,eu,es,el];left;ring
    rw [C,Int.cast_zero,y0,eη,eω]
    rcases g.Hbit with H|H
    · rw [H]
      exact gap_ok ha gap0 d.A d.P d.v d.t d.k g.Wlow g.Whigh
    · rw [H]
      exact gap_ok ha gap1 d.A d.P d.v d.t d.k g.Wlow g.Whigh
  · rw [C,Int.cast_one,mul_one] at yhi
    rw [C,Int.cast_one]
    rcases g.Hbit with H|H
    · rw [H]
      exact lit_ok ha lit0 _ _ _ _ _ _ g.Ylow yhi g.Wlow g.Whigh
    · rw [H]
      exact lit_ok ha lit1 _ _ _ _ _ _ g.Ylow yhi g.Wlow g.Whigh
end G103.Algebra
