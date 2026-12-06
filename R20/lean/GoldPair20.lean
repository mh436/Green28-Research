import TwoSites19
import SecondSide19

noncomputable section
open Finset Green28R18 Green28R19
namespace Green28R20

structure GoldPair {u w : ℝ} (W : Word u w) where
  l : ℤ
  h : ℤ
  lt : l<h
  bl : W.β l=w
  bh : W.β h=w
  only : ∀ z,W.β z=w → z=l ∨ z=h
  F : Family.Matches u w (.second 2)
  beta0 : W.β 0=1
  least : ∀ i∈W.U, i≠0 → W.a≤i
  p : ℕ
  q : ℕ
  pm : p∈W.U
  qm : q∈W.U
  ep : (p:ℤ)=(W.t:ℤ)-(h-l)
  eq : (q:ℤ)=(W.t:ℤ)+(h-l)

namespace GoldPair
variable {u w : ℝ} {W : Word u w} (G : GoldPair W)
include G

theorem unit_at {i : ℕ} (mi : i∈W.U) (nz : i≠0) : W.β i=0 := by
  let z:ℤ:=(i:ℤ)-W.t
  have hit : W.slot z i=1 := by unfold Word.slot;rw [show (W.t:ℤ)+z-i=0 by dsimp [z];omega];exact G.beta0
  have eq0 : W.slot z 0=W.β i := by unfold Word.slot;rw [show (W.t:ℤ)+z-(0:ℕ)=i by dsimp [z];omega]
  rcases W.values i with e|e|e|e|e
  · exact e
  · exact (nz (W.unique_unit mi W.zero_mem hit (eq0.trans e))).elim
  all_goals
    have live : W.Live z:=Or.inr ⟨0,W.zero_mem,by rw [eq0,e];first | exact W.alpha.up | exact W.alpha.wp | exact sub_pos.mpr W.alpha.ub,
      by rw [eq0,e];first | exact W.alpha.ub | exact W.alpha.wb | linarith only [W.alpha.up]⟩
    have cap:=(W.row z live).1
    have pos:=W.cn_pos mi hit
    omega

theorem p_pos : 0<G.p := by
  by_contra! small
  have dt:=G.ep
  have qt:=G.eq
  have e : W.slot W.t G.q=1:=by unfold Word.slot;rw [show (W.t:ℤ)+W.t-G.q=0 by omega];exact G.beta0
  have live : W.Live W.t:=Or.inl (by rw [W.at_t];exact sub_pos.mpr W.alpha.ub)
  have :=(W.row W.t live).1
  have :=W.cn_pos G.qm e
  omega

theorem first_before : (W.t:ℤ)+W.a<G.l := by
  rcases lt_trichotomy ((W.t:ℤ)+W.a) G.l with l|e|b
  · exact l
  · exact (W.alpha.wu (G.bl.symm.trans (e ▸ W.contact))).elim
  · rcases W.band G.l b with e|e|e
    · exact (W.alpha.wp.ne' (G.bl.symm.trans e)).elim
    · exact (W.alpha.wb.ne (G.bl.symm.trans e)).elim
    · exact (W.alpha.wv (G.bl.symm.trans e)).elim

theorem one_shadow {j : ℤ} (nz : W.β j≠w) (hit : 0<W.cnt j w) :
    (W.β j=0 ∨ W.β j=u) ∧ W.cnt j u=0 := by
  obtain ⟨i,mi,ei⟩:=W.find_cn hit
  have live : W.Live j:=Or.inr ⟨i,mi,by rw [ei];exact W.alpha.wp,by rw [ei];exact W.alpha.wb⟩
  have eq (X Y : ℤ) (hx : W.β j=(X:ℝ)+(Y:ℝ)*u) := (W.second_coords G.F live hx).2
  rcases W.values j with e|e|e|e|e
  · have :=eq 0 0 (by simpa using e);exact ⟨Or.inl e,by omega⟩
  · have :=eq 1 0 (by simpa using e);omega
  · have :=eq 0 1 (by simpa using e);exact ⟨Or.inr e,by omega⟩
  · have :=eq 1 (-1) (by rw [e];push_cast;ring);omega
  · exact (nz e).elim

theorem paired_zero (i : ℕ) (mi : i∈W.U) (np : i≠G.p) (nq : i≠G.q) :
    W.β (G.l+i-W.t)=0 ∧ W.β (G.h+i-W.t)=0 := by
  have dl:=G.lt
  have ep:=G.ep
  have eq:=G.eq
  have nt : i≠W.t:=fun e=>W.t_not (e ▸ mi)
  have single (k : ℤ) (bk : W.β k=w) (a : k+i-W.t≠G.l) (b : k+i-W.t≠G.h) :=
    G.one_shadow (j:=k+i-W.t) (fun e=>(G.only _ e).elim a b) (W.cn_pos mi (by
      unfold Word.slot
      rw [show (W.t:ℤ)+(k+i-W.t)-i=k by omega];exact bk))
  obtain ⟨a,na⟩:=single G.l G.bl (by omega) (by omega)
  obtain ⟨b,nb⟩:=single G.h G.bh (by omega) (by omega)
  constructor
  · apply a.resolve_right
    intro bad
    have pos:=W.cn_pos (z:=G.h+i-W.t) G.qm (x:=u) (by
      unfold Word.slot
      rwa [show (W.t:ℤ)+(G.h+i-W.t)-G.q=G.l+i-W.t by omega])
    omega
  · apply b.resolve_right
    intro bad
    have pos:=W.cn_pos (z:=G.l+i-W.t) G.pm (x:=u) (by
      unfold Word.slot
      rwa [show (W.t:ℤ)+(G.l+i-W.t)-G.p=G.h+i-W.t by omega])
    omega

theorem left_center_zero : W.β (G.l-W.t)=0 := by
  have p:=G.p_pos
  have q:=G.eq
  have d:=G.lt
  simpa using (G.paired_zero 0 W.zero_mem (by omega) (by omega)).1

theorem wing_of_u {z : ℤ} (bu : W.β z=u) (occ : 0<W.cnt z w) :
    z=G.l-(G.h-G.l) ∨ z=G.h+(G.h-G.l) := by
  obtain ⟨i,mi,hit⟩:=W.find_cn occ
  have s:=G.only _ hit
  have ep:=G.ep
  have eq:=G.eq
  have d:=G.lt
  have away : z≠G.l ∧ z≠G.h:=⟨fun e=>W.alpha.wu (G.bl.symm.trans (e ▸ bu)),fun e=>W.alpha.wu (G.bh.symm.trans (e ▸ bu))⟩
  by_cases ip : i=G.p
  · rcases s with s|s <;> omega
  by_cases iq : i=G.q
  · rcases s with s|s <;> omega
  have zz:=G.paired_zero i mi ip iq
  exfalso
  have bz : W.β z=0 := by
    rcases s with s|s
    · rw [show z=G.l+i-W.t by omega];exact zz.1
    · rw [show z=G.h+i-W.t by omega];exact zz.2
  exact W.alpha.up.ne' (bu.symm.trans bz)

end GoldPair
end Green28R20
