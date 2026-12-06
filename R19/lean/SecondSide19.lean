import SecondGrid19
import OuterFamilies19

noncomputable section
open Finset Green28R18
namespace Green28R19
namespace Word
variable {u w : ℝ} (W : Word u w)

/-- Two high slots with value v would lift to two distinct unit contributions to one output. -/
theorem high_unique_v {p} (hp : p∈W.high) : ∀ q∈W.high, ∀ r∈W.high,
    W.yy p q=1-u → W.yy p r=1-u → q=r := by
  intro q hq r hr eq er
  have pbig:=(mem_filter.mp hp).2
  have lift (b) (hb : b∈W.high) (v : W.yy p b=1-u) : W.slot (W.yIndex p-W.t) b=1 := by
    have bbig:=(mem_filter.mp hb).2
    have one:=W.lift_unit ((W.t:ℤ)+W.yIndex p-b) (by unfold yIndex;omega) v
    unfold slot
    rwa [show (W.t:ℤ)+(W.yIndex p-W.t)-b=(W.t+W.yIndex p-b)-W.t by omega]
  exact W.unique_unit (mem_filter.mp hq).1 (mem_filter.mp hr).1 (lift q hq eq) (lift r hr er)

theorem y_cross {K} (F : Family.Matches u w (.second K)) (size : W.low.card=K) {p i}
    (hp : p∈W.high) (hi : i∈W.low) : W.yy p i≠w := by
  intro bad
  have zero:= (W.y_first F size).2 p hp
  have anchor : W.yy p W.a=0 :=
    (W.ya_x0 p).trans ((W.xx_symm p 0).trans ((W.x_second F size).2 0 W.zero_low p hp))
  have pos:=W.cn_pos (mem_filter.mp hi).1 (show W.slot (W.yIndex p) i=w from bad)
  have need:=(W.second_at_zero F zero pos).1
  have gap : W.a≠i:=fun e=>W.alpha.wp.ne (anchor.symm.trans (e ▸ bad))
  have small:=W.two_missing (z:=W.yIndex p) (x:=1-u) W.a_low hi gap
    (by change W.yy p W.a≠1-u; rw [anchor];exact (sub_pos.mpr W.alpha.ub).ne)
    (by change W.yy p i≠1-u;rw [bad];exact W.alpha.wv) (W.high_unique_v hp)
  omega

theorem second_side {K} (F : Family.Matches u w (.second K)) : K+1≤W.low.card := by
  have base:=W.lower_pure (Or.inr (Or.inl rfl)) (fun _ e=>W.second_pure F e)
  by_contra! lower
  have size : W.low.card=K:=by omega
  obtain ⟨r,rl,_,wr⟩:=(W.y_first F size).1
  have anchor : W.yy r W.a=1-u := (W.ya_x0 r).trans ((W.x_second F size).1 r rl 0 W.zero_low)
  have need:=(W.second_at_w F wr (W.cn_pos W.a_mem (show W.slot (W.yIndex r) W.a=1-u from anchor))).2
  have all:=W.cover_low (need.trans size.symm) (fun p hp=>by
    change W.yy r p≠w
    rw [W.yy_symm]
    exact W.y_cross F size hp rl) W.a W.a_low
  exact W.alpha.wv (all.symm.trans anchor)
end Word
end Green28R19
