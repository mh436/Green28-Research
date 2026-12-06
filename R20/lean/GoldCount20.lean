import GoldEdges20
noncomputable section
open Finset Green28R19
namespace Green28R20.GoldPair
variable {u w : ℝ} {W : Word u w} (G : GoldPair W)
include G

theorem edge_up (x : ℤ) : RowEdge W x (x+(G.h-G.l)) := ⟨G.q,G.qm,by have :=G.eq;omega⟩
theorem edge_down (x : ℤ) : RowEdge W x (x-(G.h-G.l)) := ⟨G.p,G.pm,by have :=G.ep;omega⟩

theorem wing_sources {x y z : ℤ} (bx : W.β x=u) (by' : W.β y=u) (bz : W.β z=u)
    (xl : RowEdge W x G.l) (yh : RowEdge W y G.h) :
    (z=G.l-(G.h-G.l) → z=x) ∧ (z=G.h+(G.h-G.l) → z=y) := by
  constructor
  · intro eq
    apply G.u_meet bz bx _ xl
    exact ⟨G.q,G.qm,by have :=G.eq;omega⟩
  · intro eq
    apply G.u_meet bz by' _ yh
    exact ⟨G.p,G.pm,by have :=G.ep;omega⟩

theorem other_predecessor {x y z : ℤ} (bx : W.β x=u) (by' : W.β y=u) (bz : W.β z=u)
    (xl : RowEdge W x G.l) (yh : RowEdge W y G.h) (zx : z≠x) (zy : z≠y) :
    ∃ a,W.β a=u ∧ a≠x ∧ a≠y ∧ a≠z ∧ RowEdge W a z := by
  have wings:=G.wing_sources bx by' bz xl yh
  obtain ⟨a,ba,az⟩:=G.u_has_u bz ⟨fun e=>zx (wings.1 e),fun e=>zy (wings.2 e)⟩
  have ax : a≠x := by
    rintro rfl
    have eq:=G.forced_move bx by' bz xl yh (Or.inl az)
    have xy : RowEdge W a y:=by rw [eq];exact G.edge_up a
    exact zy (G.u_fork bz by' az xy)
  have ay : a≠y := by
    rintro rfl
    have eq:=G.forced_move bx by' bz xl yh (Or.inr az)
    have yx : RowEdge W a x:=⟨G.p,G.pm,by have :=G.ep;omega⟩
    exact zx (G.u_fork bz bx az yx)
  exact ⟨a,ba,ax,ay,fun e=>edge_no_loop z (e ▸ az),az⟩

theorem few_only {T : Finset ℤ} (memT : ∀j,j∈T ↔ W.β j=u) (few : T.card≤3)
    {x y : ℤ} (bx : W.β x=u) (by' : W.β y=u) (xl : RowEdge W x G.l) (yh : RowEdge W y G.h)
    (xy : x≠y) : T={x,y} := by
  ext z
  simp only [mem_insert,mem_singleton]
  constructor
  · intro zm
    by_contra no
    obtain ⟨zx,zy⟩:=not_or.mp no
    obtain ⟨a,ba,ax,ay,az,_⟩:=G.other_predecessor bx by' ((memT _).mp zm) xl yh zx zy
    have sub : ({a,z,x,y} : Finset ℤ)⊆T:=by
      intro k hk
      simp only [mem_insert,mem_singleton] at hk
      rcases hk with rfl|rfl|rfl|rfl
      · exact (memT _).mpr ba
      · exact zm
      · exact (memT _).mpr bx
      · exact (memT _).mpr by'
    have size:=card_le_card sub
    simp [az,ax,ay,zx,zy,xy] at size
    omega
  · rintro (rfl|rfl)
    · exact (memT _).mpr bx
    · exact (memT _).mpr by'

theorem few_u (T : Finset ℤ) (memT : ∀j,j∈T ↔ W.β j=u) (few : T.card≤3) : T.card=2 := by
  obtain ⟨x,y,bx,by',xl,yh,xy⟩:=G.pick_sources
  rw [G.few_only memT few bx by' xl yh xy]
  simp [xy]

theorem few_wings (T : Finset ℤ) (memT : ∀j,j∈T ↔ W.β j=u) (few : T.card≤3)
    (lo : ∃j∈T,j<G.l) (hi : ∃j∈T,G.h<j) :
    T={G.l-(G.h-G.l),G.h+(G.h-G.l)} := by
  obtain ⟨x,y,bx,by',xl,yh,xy⟩:=G.pick_sources
  have T2:=G.few_only memT few bx by' xl yh xy
  have all {z : ℤ} (bz : W.β z=u) : z=x ∨ z=y:=by simpa only [T2,mem_insert,mem_singleton] using (memT _).mpr bz
  obtain ⟨a,am,al⟩:=lo
  obtain ⟨b,bm,bh⟩:=hi
  have ne : y≠x+(G.h-G.l):=by
    have A:=all ((memT _).mp am);have B:=all ((memT _).mp bm);have :=G.lt
    omega
  have wing {z : ℤ} (bz : W.β z=u) : z=G.l-(G.h-G.l) ∨ z=G.h+(G.h-G.l) := by
    by_contra no
    obtain ⟨j,bj,jz⟩:=G.u_has_u bz (not_or.mp no)
    rcases all bj with e|e
    · exact ne (G.forced_move bx by' bz xl yh (Or.inl (e ▸ jz)))
    · exact ne (G.forced_move bx by' bz xl yh (Or.inr (e ▸ jz)))
  have wx:=wing bx;have wy:=wing by'
  have dl:=G.lt
  ext n
  simp only [T2,mem_insert,mem_singleton]
  omega

end Green28R20.GoldPair
