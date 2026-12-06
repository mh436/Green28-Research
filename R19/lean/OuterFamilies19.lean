import SlotGeometry19

noncomputable section
open Finset Green28R18
namespace Green28R19
namespace Word
variable {u w : ℝ} (W : Word u w)

theorem min_two : 2≤W.low.card := by
  have z : 0∈W.low:=mem_filter.mpr ⟨W.zero_mem,by have :=W.a_lt;omega⟩
  have a : W.a∈W.low:=mem_filter.mpr ⟨W.a_mem,W.a_lt⟩
  exact one_lt_card.mpr ⟨_,z,_,a,W.a_pos.ne⟩

theorem contact_slot : W.slot ((W.t:ℤ)+W.a) W.a=W.slot W.t 0 := by
  unfold slot
  congr 1
  push_cast
  ring

theorem high_no_u {p} (hp : p∈W.high) : W.slot ((W.t:ℤ)+W.a) p≠u := by
  rcases W.high_at_contact hp with e|e
  · exact e ▸ W.alpha.up.ne
  · exact e ▸ (uv_distinct W.alpha).symm

theorem first_side {K} (F : Family.Matches u w (.first K)) : K+1≤W.low.card := by
  have base:=W.lower_pure (Or.inl rfl) (fun _ h=>W.first_pure F h)
  by_contra! h
  have eq : W.low.card=K:=by omega
  have cp:=W.first_pure F W.contact
  have all:=W.cover_low (cp.1.trans eq.symm) (fun _ hp=>W.high_no_u hp)
  have at_a:=all W.a (mem_filter.mpr ⟨W.a_mem,W.a_lt⟩)
  rw [W.contact_slot] at at_a
  have pos:=W.cn_pos W.zero_mem at_a
  rcases W.first_at_v F W.at_t with alt|alt
  · omega
  · have bound:=W.add_count_le W.alpha.wu.symm (z:=(W.t:ℤ)) (fun p hp=>by rw [W.high_at_t hp];exact W.alpha.up.ne)
      (fun p hp=>by rw [W.high_at_t hp];exact W.alpha.wp.ne)
    have k2:=F.1
    omega

theorem gold_earliest {n : ℤ} (F : Family.Matches u w .golden) (hit : W.β n=w) : 2*(W.t:ℤ)≤n := by
  by_contra! bad
  let z:=n-W.t
  have slot0 : W.slot z 0=w := by unfold slot;rw [show (W.t:ℤ)+z-(0:ℕ)=n by dsimp [z];omega];exact hit
  have live : W.Live z:=Or.inr ⟨0,W.zero_mem,by rw [slot0];exact W.alpha.wp,by rw [slot0];exact W.alpha.wb⟩
  have non:=W.cn_pos W.zero_mem slot0
  have kill (X : ℤ) (ctr : W.β z=(X:ℝ)) : False := by
    have m:=(W.coordinates live (T:=-1) (N:=-1) (a:=2) (c:=-3) (X:=X) (Y:=0)
      (by push_cast;nlinarith only [F.1]) (by push_cast;nlinarith only [F.1,F.2]) (by simpa using ctr)).1
    omega
  rcases W.early z (by dsimp [z];omega) with e|e
  · exact kill 0 (by simpa using e)
  · exact kill 1 (by simpa using e)

theorem golden_side (F : Family.Matches u w .golden) : 3≤W.low.card := by
  by_contra! h
  have size:=W.min_two
  have eq : W.low.card=2:=by omega
  have cp:=(W.gold_pure F W.contact).2 _ W.a_mem
  rw [W.contact_slot] at cp
  have zero : 0∈W.low:=mem_filter.mpr ⟨W.zero_mem,by have :=W.a_lt;omega⟩
  rcases W.gold_at_v F W.at_t with alt|alt
  · have cover:=W.cover_low (alt.2.1.trans eq.symm) (fun _ hp=>by rw [W.high_at_t hp];exact (sub_pos.mpr W.alpha.ub).ne)
    have v:=cover 0 zero
    rcases cp with z|e
    · exact (sub_pos.mpr W.alpha.ub).ne' (v.symm.trans z)
    · exact (uv_distinct W.alpha) (e.symm.trans v)
  · obtain ⟨i,_,ew⟩:=W.find_cn (show 0<W.cnt W.t w by omega)
    have lo:=W.gold_earliest F ew
    change 2*(W.t:ℤ)≤(W.t:ℤ)+W.t-i at lo
    have iz : i=0:=by omega
    rw [iz] at ew
    rcases cp with z|e
    · exact W.alpha.wp.ne' (ew.symm.trans z)
    · exact W.alpha.wu (ew.symm.trans e)
end Word
end Green28R19
