import GoldPair20

noncomputable section
open Finset Green28R18 Green28R19
namespace Green28R20
private theorem exhaust_three {U : Finset ℕ} {a b c : ℕ} (aU : a∈U) (bU : b∈U) (cU : c∈U)
    (ab : a≠b) (ac : a≠c) (bc : b≠c) (cap : U.card≤3) : ∀ i∈U,i=a ∨ i=b ∨ i=c := by
  have sub : ({a,b,c}:Finset ℕ)⊆U := by
    intro x hx
    simp only [mem_insert,mem_singleton] at hx
    rcases hx with rfl|rfl|rfl
    · exact aU
    · exact bU
    · exact cU
  have eq:=eq_of_subset_of_card_le sub (by simpa [ab,ac,bc] using cap)
  intro i hi
  simpa only [mem_insert,mem_singleton] using (show i∈({a,b,c}:Finset ℕ) from eq.symm ▸ hi)

namespace GoldPair
variable {u w : ℝ} {W : Word u w} (G : GoldPair W)
include G

theorem low_four : 4≤W.low.card := by
  by_contra! cap'
  have cap : W.low.card≤3:=by omega
  have d:=G.lt
  have ep:=G.ep
  have eq:=G.eq
  have pp:=G.p_pos
  have qp : G.q≠0:=by omega
  have q0:=G.unit_at G.qm qp
  have vp : 0<1-u:=sub_pos.mpr W.alpha.ub
  have vo : 1-u≠1:=by have :=W.alpha.up;linarith
  have pl : G.p∈W.low:=mem_filter.mpr ⟨G.pm,by omega⟩
  have p0 : W.slot W.t G.p=0:=by unfold Word.slot;rw [show (W.t:ℤ)+W.t-G.p=G.q by omega];exact q0
  have fst:=(W.second_pure G.F W.at_t).1
  have two : 1<(sites W.U (W.slot W.t) (1-u)).card:=by change 1<W.cnt W.t (1-u);omega
  obtain ⟨i,mi,j,mj,ij⟩:=one_lt_card.mp two
  obtain ⟨iu,iv⟩:=mem_filter.mp mi
  obtain ⟨ju,jv⟩:=mem_filter.mp mj
  have low {n} (hn : n∈W.U) (val : W.slot W.t n=1-u) : n∈W.low:=(W.split_index hn).resolve_right
    (fun high=>vp.ne' (val.symm.trans (W.high_at_t high)))
  have ip : i≠G.p:=fun e=>vp.ne' (iv.symm.trans (e.symm ▸ p0))
  have jp : j≠G.p:=fun e=>vp.ne' (jv.symm.trans (e.symm ▸ p0))
  have zerov : W.slot W.t 0=1-u:=by
    rcases exhaust_three (low iu iv) (low ju jv) pl ij ip jp cap _ W.zero_low with e|e|e
    · rwa [e]
    · rwa [e]
    · omega
  have aa:=W.contact_slot.trans zerov
  have cnt:=(W.second_at_u G.F W.contact (W.cn_pos W.a_mem aa)).2.2
  have wing:=G.wing_of_u W.contact (by omega : 0<W.cnt ((W.t:ℤ)+W.a) w)
  have before:=G.first_before
  have whereL : (W.t:ℤ)+W.a=G.l-(G.h-G.l):=by omega
  have neq : W.a≠G.p:=by
    intro same
    have pure:= (W.second_pure G.F (show W.β ((W.t:ℤ)+W.t)=1-u by simpa [Word.slot] using zerov)).2 G.q G.qm
    have atq : W.slot ((W.t:ℤ)+W.t) G.q=u:=by
      unfold Word.slot
      rw [show (W.t:ℤ)+(W.t+W.t)-G.q=(W.t:ℤ)+W.a by omega]
      exact W.contact
    rcases pure with e|e
    · exact W.alpha.up.ne' (atq.symm.trans e)
    · exact uv_distinct W.alpha (atq.symm.trans e)
  have ap:=G.least _ G.pm (by omega)
  have apos:=W.a_pos
  have poss:=exhaust_three W.zero_low W.a_low pl (by omega) (by omega) neq cap
  let z:=G.l-W.t
  have slot0 : W.slot z 0=w:=by unfold Word.slot;rw [show (W.t:ℤ)+z-(0:ℕ)=G.l by dsimp [z];omega];exact G.bl
  have slota : W.slot z W.a=0:=by unfold Word.slot;rw [show (W.t:ℤ)+z-W.a=G.q by dsimp [z];omega];exact q0
  have card:=(W.second_at_zero G.F G.left_center_zero (W.cn_pos W.zero_mem slot0)).1
  have many : 1<(sites W.U (W.slot z) (1-u)).card:=by change 1<W.cnt z (1-u);dsimp [z];omega
  obtain ⟨p,mp,r,mr,pr⟩:=one_lt_card.mp many
  have equalp (k : ℕ) (mk : k∈sites W.U (W.slot z) (1-u)) : k=G.p:=by
    obtain ⟨mem,v⟩:=mem_filter.mp mk
    have lo : (W.t:ℤ)≤(W.t:ℤ)+z-k:=by
      by_contra! bad
      rcases W.early _ bad with e|e
      · exact vp.ne' (v.symm.trans e)
      · exact vo (v.symm.trans e)
    have kl : k∈W.low:=mem_filter.mpr ⟨mem,by dsimp [z] at lo;omega⟩
    rcases poss _ kl with e|e|e
    · exact (W.alpha.wv (slot0.symm.trans (e ▸ v))).elim
    · exact (vp.ne' ((e ▸ v).symm.trans slota)).elim
    · exact e
  exact pr ((equalp p mp).trans (equalp r mr).symm)
end GoldPair
end Green28R20
