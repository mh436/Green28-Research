import EndpointUnits

noncomputable section
open Polynomial Green28 Green28R17
namespace Green28R18

inductive Letter | zero | one | u | v | w deriving DecidableEq, Repr
def Letter.value (u w : ℝ) : Letter → ℝ
  | .zero => 0 | .one => 1 | .u => u | .v => 1-u | .w => w

def letterOf (u _w x : ℝ) : Letter :=
  if x=0 then .zero else if x=1 then .one else if x=u then .u else if x=1-u then .v else .w

theorem uv_distinct {u w} (A : Alphabet u w) : u≠1-u := by
  intro e; apply A.irr (1/2); norm_num; linarith only [e]

theorem letter_right {u w} (A : Alphabet u w) (s : Letter) :
    letterOf u w (s.value u w)=s := by
  have up:=A.up;have ub:=A.ub
  have v0 : 1-u≠0 := (sub_pos.mpr ub).ne'
  have v1 : 1-u≠1 := by linarith only [up]
  cases s <;> simp [letterOf, Letter.value,up.ne',ub.ne, v0,v1,(uv_distinct A).symm,
    A.wp.ne',A.wb.ne,A.wu,A.wv]

theorem letter_left {u w x} (h : x=0 ∨ x=1 ∨ x=u ∨ x=1-u ∨ x=w) :
    (letterOf u w x).value u w=x := by
  unfold letterOf
  split_ifs with a b c d
  · exact a.symm
  · exact b.symm
  · exact c.symm
  · exact d.symm
  · exact ((((h.resolve_left a).resolve_left b).resolve_left c).resolve_left d).symm

def IsBit (x : ℝ) := x=0 ∨ x=1

/-- A finite polynomial gives a word indexed on all integers, padded by zero on both sides. -/
structure FourWord (u w : ℝ) where
  a : ℤ
  t : ℤ
  b : ℤ
  d : ℤ
  positive : 0<a
  left : a<t
  right : t<b
  last : b<d
  get : ℤ→Letter
  negative : ∀ z, z<0 → get z=.zero
  before : ∀ z, z<t → get z=.zero ∨ get z=.one
  atZero : get 0=.one
  atA : get a=.zero
  atT : get t=.v
  atB : get b=.zero
  atD : get d=.zero
  atContact : get (a+t)=.u
  binary : ∀ z, IsBit (u*(get z).value u w+(get (z+t)).value u w+
      (get (z+t-a)).value u w+(get (z+t-b)).value u w+(get (z+t-d)).value u w)

theorem letter_nonneg {u w} (A : Alphabet u w) (x : Letter) : 0≤x.value u w := by
  cases x <;> simp only [Letter.value] <;>
    first | exact le_rfl | exact zero_le_one | exact A.up.le | exact (sub_pos.mpr A.ub).le | exact A.wp.le

def Shape (u w : ℝ) : Prop :=
  let h:=1-u*(1-u)
  h=2*u ∨ h=2*(1-u) ∨ h=2*w ∨ h=u+w ∨ h=(1-u)+w

private theorem first_sum {u v x y s r : ℝ} (uv : 0<u*v) (xp : 0≤x) (yp : 0≤y)
    (ss : IsBit s) (rr : IsBit r) (out : IsBit (u*v+x+y+s+r)) : x+y=1-u*v := by
  rcases ss with hs|hs <;> rcases rr with hr|hr <;> rcases out with ho|ho <;>
    linarith only [hs,hr,ho,uv,xp,yp]

private theorem shape_pair {u w : ℝ} (A : Alphabet u w) (wh : w≠1-u*(1-u)) (x y : Letter)
    (e : x.value u w+y.value u w=1-u*(1-u)) : Shape u w := by
  let h:=1-u*(1-u)
  change _=h at e
  have up:=A.up
  have vp : 0<1-u:=sub_pos.mpr A.ub
  have hu : u<h := by dsimp [h];nlinarith only [sq_pos_of_pos vp]
  have hv : 1-u<h := by dsimp [h];nlinarith only [sq_pos_of_pos up]
  have hb : h<1 := by dsimp [h];nlinarith only [mul_pos up vp]
  have hh:=lt_trans up hu
  change w≠h at wh
  change h=2*u ∨ h=2*(1-u) ∨ h=2*w ∨ h=u+w ∨ h=(1-u)+w
  cases x <;> cases y <;> simp only [Letter.value] at e <;>
    first | (exfalso;apply wh;linarith only [e]) |
      (exfalso;linarith only [e,hu,hv,hb,hh,A.up,A.wp,A.ub,A.wb]) |
      (left;linarith only [e]) | (right;left;linarith only [e]) |
      (right;right;left;linarith only [e]) | (right;right;right;left;linarith only [e]) |
      (right;right;right;right;linarith only [e])

theorem word_shape {u w} (A : Alphabet u w) (W : FourWord u w) (wh : w≠1-u*(1-u)) :
    Shape u w := by
  have tv:=W.binary W.t
  rw [W.atT] at tv
  let x:=W.get (W.t+W.t)
  let y:=W.get (W.t+W.t-W.a)
  let v:=1-u
  have vp : 0<v := sub_pos.mpr A.ub
  have uv:=mul_pos A.up vp
  have xx:=letter_nonneg A x;have yy:=letter_nonneg A y
  have zb:=W.before (W.t+W.t-W.b) (by have := W.right;omega)
  have zd:=W.before (W.t+W.t-W.d) (by have := W.right;have := W.last;omega)
  have bitVal {q : Letter} (h : q=.zero ∨ q=.one) : IsBit (q.value u w) := by
    rcases h with rfl|rfl
    · exact Or.inl rfl
    · exact Or.inr rfl
  exact shape_pair A wh x y (first_sum uv xx yy (bitVal zb) (bitVal zd) tv)
end Green28R18
