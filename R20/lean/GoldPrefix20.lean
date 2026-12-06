import GoldPair20
noncomputable section
open Finset Green28R18 Green28R19
namespace Green28R20.GoldPair
variable {u w : ℝ} {W : Word u w} (G : GoldPair W)
include G

theorem no_w_before {n : ℤ} (early : n<G.l) : W.cnt (n-W.t) w=0 := by
  by_contra hz
  obtain ⟨i,_,hit⟩:=W.find_cn (Nat.pos_of_ne_zero hz)
  have cases:=G.only _ hit
  have :=G.lt
  omega

theorem u_before_left (wing : W.β (G.l-(G.h-G.l))=u) :
    ∃ i : ℤ,i<G.l ∧ W.β i=u ∧ i≠(W.t:ℤ)+W.a := by
  by_contra! missing
  have d:=G.lt
  have ep:=G.ep
  have pp:=G.p_pos
  have wl:=missing _ (by omega : G.l-(G.h-G.l)<G.l) wing
  let k:=G.l-W.t
  have delta : k-(W.a:ℤ)<W.t:=by dsimp [k];omega
  have vp:=sub_pos.mpr W.alpha.ub
  have vo : 1-u≠1:=by have:=W.alpha.up;linarith
  have dis:=W.two_translates G.lt G.bl G.bh G.only
    (by have :=G.F.2.1;norm_num at this;linarith only [this]) G.F.2.2
  have avoid {p : ℕ} (mp : p∈W.U) : (p:ℤ)≠k:=by
    intro e
    exact dis p mp W.a W.a_mem (by omega)
  have zero_w {p : ℕ} (early : (p:ℤ)<k) : W.cnt p w=0:=by
    have ret:=G.no_w_before (n:=(W.t:ℤ)+p) (by dsimp [k] at early;omega)
    rwa [show (W.t:ℤ)+p-W.t=p by omega] at ret
  have down {p : ℕ} (mp : p∈W.U) (pos : p≠0) (early : (p:ℤ)<k) : p-W.a∈W.U := by
    have zp:=G.unit_at mp pos
    have sv : W.slot (p:ℤ) p=1-u:=by unfold Word.slot;simpa using W.at_t

    have live : W.Live p:=Or.inr ⟨p,mp,by rw [sv];exact vp,by rw [sv];have:=W.alpha.up;linarith⟩
    have pair:=(W.second_coords G.F live (X:=0) (Y:=0) (by simpa using zp)).2
    have z:=zero_w early
    obtain ⟨i,mi,hit⟩:=W.find_cn (show 0<W.cnt p u by omega)
    have loc:=missing _ (by dsimp [k] at early;omega : (W.t:ℤ)+p-i<G.l) hit
    exact (show i=p-W.a by omega) ▸ mi
  have edge0 : W.slot k 0=w:=by unfold Word.slot;rw [show (W.t:ℤ)+k-(0:ℕ)=G.l by dsimp [k];omega];exact G.bl
  have cv:=(W.second_at_zero G.F G.left_center_zero (W.cn_pos W.zero_mem edge0)).1
  have ne : 1<(sites W.U (W.slot k) (1-u)).card:=by change 1<W.cnt k (1-u);dsimp [k];omega
  obtain ⟨p,mp,q,mq,pq⟩:=one_lt_card.mp ne
  have shift {i : ℕ} (mi : i∈sites W.U (W.slot k) (1-u)) :
      W.a≤i ∧ i-W.a∈W.U ∧ W.slot (k-W.a) (i-W.a)=1-u := by
    obtain ⟨mem,val⟩:=mem_filter.mp mi
    have iz : i≠0:=by intro e;exact W.alpha.wv (edge0.symm.trans (e ▸ val))
    have ai:=G.least i mem iz
    have g : (W.t:ℤ)≤(W.t:ℤ)+k-i:=by
      by_contra! bad
      rcases W.early _ bad with e|e
      · exact vp.ne' (val.symm.trans e)
      · exact vo (val.symm.trans e)
    refine ⟨ai,down mem iz (by have :=avoid mem;omega),?_⟩
    unfold Word.slot at val ⊢
    rwa [show (W.t:ℤ)+(k-W.a)-(i-W.a:ℕ)=(W.t:ℤ)+k-i by omega]
  obtain ⟨ap,pm,pv⟩:=shift mp
  obtain ⟨aq,qm,qv⟩:=shift mq
  have two : 1<W.cnt (k-W.a) (1-u):=one_lt_card.mpr
    ⟨_,mem_filter.mpr ⟨pm,pv⟩,_,mem_filter.mpr ⟨qm,qv⟩,by omega⟩
  have nw:=G.no_w_before (n:=G.l-W.a) (by have:=W.a_pos;omega)
  rw [show G.l-W.a-W.t=k-W.a by dsimp [k];omega] at nw
  have live : W.Live (k-W.a):=Or.inr ⟨_,pm,by rw [pv];exact vp,by rw [pv];have:=W.alpha.up;linarith⟩
  have rule (X : ℤ) (ctr : W.β (k-W.a)=(X:ℝ)) :=
    (W.second_coords G.F live (X:=X) (Y:=0) (by simpa using ctr)).1
  rcases W.early (k-W.a) delta with e|e
  · have:=rule 0 (by simpa using e);omega
  · have:=rule 1 (by simpa using e);omega

end Green28R20.GoldPair
