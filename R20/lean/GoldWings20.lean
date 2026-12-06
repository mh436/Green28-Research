import GoldCount20
noncomputable section
open Finset Green28R19
namespace Green28R20.GoldPair
variable {u w : ℝ} {W : Word u w} (G : GoldPair W)
include G

private theorem no_spare_predecessor (S : Finset ℤ) {z : ℤ} (out : z∉S)
    (within : ∀ j∈S,W.β j=u) (bz : W.β z=u)
    (cover : ∀ j∈S, ∃ i∈S,RowEdge W i j) (ex : ∃ i∈S,RowEdge W i z) : False := by
  classical
  have all (j) (m : j∈insert z S) : ∃ i∈S,RowEdge W i j:=by
    rcases mem_insert.mp m with eq|inc
    · rwa [eq]
    · exact cover j inc
  let f (j : ℤ) := if m : j∈insert z S then (all j m).choose else 0
  have ok (j) (m : j∈insert z S) : f j∈S ∧ RowEdge W (f j) j := by
    dsimp only [f]
    rw [dif_pos m]
    exact (all j m).choose_spec
  have val (j) (m : j∈insert z S) : W.β j=u:=by
    rcases mem_insert.mp m with rfl|inc
    · exact bz
    · exact within j inc
  have bound:=card_le_card_of_injOn f (fun j hj=>(ok j hj).1)
    (fun j hj k hk eq=>G.u_fork (val j hj) (val k hk) (ok j hj).2 (by rw [eq];exact (ok k hk).2))
  rw [card_insert_of_not_mem out] at bound
  omega

theorem wings_synchronized (T : Finset ℤ) (memT : ∀j,j∈T ↔ W.β j=u) :
    (W.β (G.l-(G.h-G.l))=0 ∧ W.β (G.h+(G.h-G.l))=0) ∨
    (W.β (G.l-(G.h-G.l))=u ∧ W.β (G.h+(G.h-G.l))=u) := by
  obtain ⟨x,y,bx,by',xl,yh,xy⟩:=G.pick_sources
  let l:=G.l-(G.h-G.l)
  let h:=G.h+(G.h-G.l)
  have lo (z) (bz : W.β z=u) :=G.wing_sources bx by' bz xl yh
  have d:=G.lt
  have ep:=G.ep
  have eq:=G.eq
  have liveL : 0<W.cnt l w:=W.cn_pos G.pm (by
    unfold Word.slot;rw [show (W.t:ℤ)+l-G.p=G.l by dsimp [l];omega];exact G.bl)
  have liveH : 0<W.cnt h w:=W.cn_pos G.qm (by
    unfold Word.slot;rw [show (W.t:ℤ)+h-G.q=G.h by dsimp [h];omega];exact G.bh)
  have la:=(G.one_shadow (j:=l) (fun e=>by rcases G.only _ e with e|e <;> dsimp [l] at e <;> omega) liveL).1
  have ha:=(G.one_shadow (j:=h) (fun e=>by rcases G.only _ e with e|e <;> dsimp [h] at e <;> omega) liveH).1
  by_cases step : y=x+(G.h-G.l)
  · left
    constructor
    · apply la.resolve_right
      intro u'
      have lhs:= (lo l u').1 rfl
      exact W.alpha.wu (G.bl.symm.trans (show W.β G.l=u by rwa [show G.l=y by dsimp [l] at lhs;omega]))
    · apply ha.resolve_right
      intro u'
      have rhs:=(lo h u').2 rfl
      exact W.alpha.wu (G.bh.symm.trans (show W.β G.h=u by rwa [show G.h=x by dsimp [h] at rhs;omega]))
  · let S:=T.filter (fun j=>j≠x ∧ j≠y)
    have cover (z) (mz : z∈S) : ∃ j∈S,RowEdge W j z:=by
      obtain ⟨zt,zx,zy⟩:=mem_filter.mp mz
      obtain ⟨a,ba,ax,ay,_,az⟩:=G.other_predecessor bx by' ((memT _).mp zt) xl yh zx zy
      exact ⟨a,mem_filter.mpr ⟨(memT _).mpr ba,ax,ay⟩,az⟩
    have limit (j) (bj : W.β j=u) (away : j∉S) : j=l ∨ j=h:=by
      by_contra no
      obtain ⟨a,ba,aj⟩:=G.u_has_u bj (not_or.mp no)
      have ax : a≠x:=fun e=>step (G.forced_move bx by' bj xl yh (Or.inl (e ▸ aj)))
      have ay : a≠y:=fun e=>step (G.forced_move bx by' bj xl yh (Or.inr (e ▸ aj)))
      exact G.no_spare_predecessor S away (fun i m=>(memT _).mp (mem_filter.mp m).1) bj cover
        ⟨a,mem_filter.mpr ⟨(memT _).mpr ba,ax,ay⟩,aj⟩
    have wx:=limit x bx (by simp [S])
    have wy:=limit y by' (by simp [S])
    right
    change W.β l=u ∧ W.β h=u
    rcases wx with wx|wx <;> rcases wy with wy|wy
    · exact (xy (wx.trans wy.symm)).elim
    · exact ⟨wx ▸ bx,wy ▸ by'⟩
    · exact ⟨wy ▸ by',wx ▸ bx⟩
    · exact (xy (wx.trans wy.symm)).elim
end Green28R20.GoldPair
