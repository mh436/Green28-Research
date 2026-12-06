import GoldPair20

noncomputable section
open Finset Green28R18 Green28R19
namespace Green28R20

def RowEdge {u w : ℝ} (W : Word u w) (x y : ℤ) := ∃ p∈W.U, y=x+p-W.t

namespace GoldPair
variable {u w : ℝ} {W : Word u w} (G : GoldPair W)
include G

theorem coord2 (z X Y : ℤ) (live : W.Live z) (e : W.β z=(X:ℝ)+(Y:ℝ)*u) :
    (W.cnt z u:ℤ)+W.cnt z w=1-X :=
  (W.second_coords G.F live e).2

theorem u_solo {z : ℤ} : W.cnt z u≤1 := by
  by_contra! many
  obtain ⟨i,mi,hit⟩:=W.find_cn (lt_trans Nat.zero_lt_one many)
  have live : W.Live z:=Or.inr ⟨i,mi,by rw [hit];exact W.alpha.up,by rw [hit];exact W.alpha.ub⟩
  have eq:= (W.row z live).2
  have q:=G.F.2.1
  norm_num at q
  have gt : (1:ℝ)<2*u:=by
    by_contra! le
    nlinarith only [q,le,mul_le_mul_of_nonneg_right le W.alpha.up.le,W.alpha.up]
  have cmp:=mul_le_mul_of_nonneg_right (show (2:ℝ)≤(W.cnt z u:ℝ) by exact_mod_cast many) W.alpha.up.le
  linarith only [eq,gt,cmp,mul_nonneg W.alpha.up.le (W.nonneg z),
    mul_nonneg (Nat.cast_nonneg (α:=ℝ) (W.cnt z (1-u))) (sub_nonneg.mpr W.alpha.ub.le),
    mul_nonneg (Nat.cast_nonneg (α:=ℝ) (W.cnt z w)) W.alpha.wp.le]

omit G in
theorem edge_no_loop (x : ℤ) : ¬RowEdge W x x := by
  rintro ⟨p,mp,e⟩
  exact W.t_not (show W.t∈W.U by rwa [show W.t=p by omega])

theorem u_meet {x y z : ℤ} (bx : W.β x=u) (by' : W.β y=u)
    (ex : RowEdge W x z) (ey : RowEdge W y z) : x=y := by
  obtain ⟨p,mp,ep⟩:=ex
  obtain ⟨q,mq,eq⟩:=ey
  have hit (i : ℕ) (e : ℤ) (val : W.β e=u) (idx : z=e+i-W.t) : W.slot z i=u := by
    unfold Word.slot;rw [show (W.t:ℤ)+z-i=e by omega];exact val
  have same:=card_le_one.mp (G.u_solo (z:=z)) p (mem_filter.mpr ⟨mp,hit _ _ bx ep⟩) q (mem_filter.mpr ⟨mq,hit _ _ by' eq⟩)
  omega

theorem u_fork {x y z : ℤ} (by' : W.β y=u) (bz : W.β z=u)
    (ey : RowEdge W x y) (ez : RowEdge W x z) : y=z := by
  obtain ⟨p,mp,ep⟩:=ey
  obtain ⟨q,mq,eq⟩:=ez
  exact G.u_meet by' bz (z:=y+z-x) ⟨q,mq,by omega⟩ ⟨p,mp,by omega⟩

theorem w_has_u {z : ℤ} (bz : W.β z=w) : ∃ x,W.β x=u ∧ RowEdge W x z := by
  have live : W.Live z:=Or.inl (by rw [bz];exact W.alpha.wp)
  have eq:=G.coord2 z (-1) 2 live (by rw [bz,G.F.2.2];have q:=G.F.2.1;norm_num at q;push_cast;nlinarith only [q])
  have small : W.cnt z w≤1:=by
    rcases G.only z bz with e|e
    · rw [e];exact W.single_partner G.only
    · rw [e];exact W.single_partner (l:=G.h) (h:=G.l) (fun n b=>(G.only n b).symm)
  obtain ⟨p,mp,bp⟩:=W.find_cn (show 0<W.cnt z u by omega)
  exact ⟨_,bp,p,mp,by omega⟩

theorem u_has_u {z : ℤ} (bz : W.β z=u) (off : z≠G.l-(G.h-G.l) ∧ z≠G.h+(G.h-G.l)) :
    ∃ x,W.β x=u ∧ RowEdge W x z := by
  have non : W.cnt z w=0:=by
    by_contra! nz
    exact (G.wing_of_u bz (Nat.pos_of_ne_zero nz)).elim off.1 off.2
  have eq:=G.coord2 z 0 1 (Or.inl (by rw [bz];exact W.alpha.up)) (by simpa using bz)
  obtain ⟨p,mp,bp⟩:=W.find_cn (show 0<W.cnt z u by omega)
  exact ⟨_,bp,p,mp,by omega⟩

theorem common_shift {x y z : ℤ} (bz : W.β z=w) (by' : W.β y=u)
    (xz : RowEdge W x z) (xy : RowEdge W x y) : W.β (y+z-x)=w := by
  obtain ⟨p,mp,ep⟩:=xz
  obtain ⟨q,mq,eq⟩:=xy
  by_contra neq
  have wu : W.slot (y+z-x) q=w:=by unfold Word.slot;rw [show (W.t:ℤ)+(y+z-x)-q=z by omega];exact bz
  have uv : W.slot (y+z-x) p=u:=by unfold Word.slot;rw [show (W.t:ℤ)+(y+z-x)-p=y by omega];exact by'
  have no:=(G.one_shadow neq (W.cn_pos mq wu)).2
  have pos:=W.cn_pos mp uv
  omega

theorem pick_sources : ∃ x y,W.β x=u ∧ W.β y=u ∧ RowEdge W x G.l ∧ RowEdge W y G.h ∧ x≠y := by
  obtain ⟨x,bx,p,mp,ep⟩:=G.w_has_u G.bl
  obtain ⟨y,by',q,mq,eq⟩:=G.w_has_u G.bh
  refine ⟨x,y,bx,by',⟨p,mp,ep⟩,⟨q,mq,eq⟩,?_⟩
  intro same
  have norm:=G.F.2.1
  norm_num at norm
  have dis:=W.two_translates G.lt G.bl G.bh G.only (by linarith only [norm]) G.F.2.2
  exact dis q mq p mp (by omega)

theorem forced_move {x y z : ℤ} (bx : W.β x=u) (by' : W.β y=u) (bz : W.β z=u)
    (ex : RowEdge W x G.l) (ey : RowEdge W y G.h) :
    (RowEdge W x z ∨ RowEdge W y z) → y=x+(G.h-G.l) := by
  have ne (a b : ℤ) (edge : RowEdge W a b) : b≠a:=by rintro rfl;exact edge_no_loop _ edge
  rintro (edge|edge)
  · have nz:=ne _ _ edge
    have meet:=G.common_shift G.bl bz ex edge
    have same : z+G.l-x=G.h:=(G.only _ meet).resolve_left (by omega)
    obtain ⟨p,mp,ep⟩:=ex
    have :=G.u_meet bz by' (z:=G.h) ⟨p,mp,by omega⟩ ey
    omega
  · have nz:=ne _ _ edge
    have meet:=G.common_shift G.bh bz ey edge
    have same : z+G.h-y=G.l:=(G.only _ meet).resolve_right (by omega)
    obtain ⟨q,mq,eq⟩:=ey
    have :=G.u_meet bz bx (z:=G.l) ⟨q,mq,by omega⟩ ex
    omega

end GoldPair
end Green28R20
