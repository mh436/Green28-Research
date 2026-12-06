import FamilyRows19
noncomputable section
open Finset Green28R18
namespace Green28R19
namespace Word
variable {u w : ℝ} (W : Word u w)

theorem sub_low {z x} (ex : ∀ i∈W.high,W.slot z i≠x) : sites W.U (W.slot z) x⊆W.low := by
  intro i hi
  obtain ⟨mem,e⟩:=mem_filter.mp hi
  exact (W.split_index mem).resolve_right (fun hh=>ex i hh e)

theorem cover_low {z x} (eq : W.cnt z x=W.low.card) (ex : ∀ i∈W.high,W.slot z i≠x) :
    ∀ i∈W.low, W.slot z i=x := by
  have same:=eq_of_subset_of_card_le (W.sub_low ex) eq.ge
  intro i hi
  rw [←same] at hi
  exact (mem_filter.mp (show i∈W.U.filter (fun n=>W.slot z n=x) from hi)).2

theorem lower_pure {K x} (hx : x=u ∨ x=1-u ∨ x=w)
    (pure : ∀ z,W.β z=x → W.Pure z x K) : K≤W.low.card := by
  obtain ⟨n,e,first⟩:=W.first x hx
  have ex (i) (hi : i∈W.high) : W.slot n i≠x:=by
    have high:=(mem_filter.mp hi).2
    apply first
    omega
  have le:=card_le_card (W.sub_low ex)
  exact (pure n e).1 ▸ le

theorem add_count_le {z x y} (ne : x≠y) (ex : ∀ i∈W.high,W.slot z i≠x)
    (ey : ∀ i∈W.high,W.slot z i≠y) : W.cnt z x+W.cnt z y≤W.low.card := by
  let S:=sites W.U (W.slot z) x
  let T:=sites W.U (W.slot z) y
  have dis : Disjoint S T:=disjoint_left.mpr (fun _ h g=>ne ((mem_filter.mp h).2.symm.trans (mem_filter.mp g).2))
  have le:=card_le_card (union_subset (W.sub_low ex) (W.sub_low ey))
  rw [card_union_of_disjoint dis] at le
  exact le

theorem one_unit_at_most (z : ℤ) : W.cnt z 1≤1 := by
  have bit:=W.bits z
  change IsBit (u*W.β z+∑ i∈W.U,W.slot z i) at bit
  rw [count_mass W.U (W.slot z) W.alpha (fun i _=>W.values _)] at bit
  change IsBit (u*W.β z+((W.cnt z 1:ℝ)+(W.cnt z u:ℝ)*u+(W.cnt z (1-u):ℝ)*(1-u)+(W.cnt z w:ℝ)*w)) at bit
  have a:=mul_nonneg W.alpha.up.le (W.nonneg z)
  have b:=mul_nonneg (Nat.cast_nonneg (α:=ℝ) (W.cnt z u)) W.alpha.up.le
  have c:=mul_nonneg (Nat.cast_nonneg (α:=ℝ) (W.cnt z (1-u))) (sub_nonneg.mpr W.alpha.ub.le)
  have d:=mul_nonneg (Nat.cast_nonneg (α:=ℝ) (W.cnt z w)) W.alpha.wp.le
  have e : (W.cnt z 1:ℝ)≤1:=by rcases bit with h|h <;> linarith only [a,b,c,d,h]
  exact_mod_cast e

theorem unique_unit {z i j} (hi : i∈W.U) (hj : j∈W.U) (ei : W.slot z i=1) (ej : W.slot z j=1) : i=j := by
  have cap:=card_le_one.mp (W.one_unit_at_most z)
  exact cap i (mem_filter.mpr ⟨hi,ei⟩) j (mem_filter.mpr ⟨hj,ej⟩)

theorem high_at_t {p} (hp : p∈W.high) : W.slot W.t p=0 := by
  have gt:=(mem_filter.mp hp).2
  have bit:=W.early ((W.t:ℤ)+W.t-p) (by omega)
  change W.slot W.t p=0 ∨ W.slot W.t p=1 at bit
  have row:=W.row W.t (Or.inl (by rw [W.at_t];exact sub_pos.mpr W.alpha.ub))
  exact bit.resolve_right (fun h=>by have :=W.cn_pos (mem_filter.mp hp).1 h;omega)

theorem high_at_contact {p} (hp : p∈W.high) : W.slot ((W.t:ℤ)+W.a) p=0 ∨ W.slot ((W.t:ℤ)+W.a) p=1-u := by
  have gh:=(mem_filter.mp hp).2
  have band:=W.band ((W.t:ℤ)+(W.t+W.a)-p) (by omega)
  change W.slot ((W.t:ℤ)+W.a) p=0 ∨ W.slot ((W.t:ℤ)+W.a) p=1 ∨ W.slot ((W.t:ℤ)+W.a) p=1-u at band
  rcases band with e|e|e
  · exact Or.inl e
  · have dead:=(W.row ((W.t:ℤ)+W.a) (Or.inl (by rw [W.contact];exact W.alpha.up))).1
    have pos:=W.cn_pos (mem_filter.mp hp).1 e
    omega
  · exact Or.inr e

theorem two_missing {z x i j} (hi : i∈W.low) (hj : j∈W.low) (ne : i≠j)
    (ei : W.slot z i≠x) (ej : W.slot z j≠x)
    (one : ∀ p∈W.high,∀ q∈W.high,W.slot z p=x → W.slot z q=x → p=q) :
    W.cnt z x<W.low.card := by
  let H:=sites W.high (W.slot z) x
  have hc : H.card≤1:=card_le_one.mpr (fun p hp q hq=>one p (mem_filter.mp hp).1 q (mem_filter.mp hq).1
    (mem_filter.mp hp).2 (mem_filter.mp hq).2)
  have sub : sites W.U (W.slot z) x⊆((W.low.erase i).erase j)∪H := by
    intro n hn
    obtain ⟨mem,e⟩:=mem_filter.mp hn
    rcases W.split_index mem with l|h
    · exact mem_union_left _ (mem_erase.mpr ⟨fun f=>ej (f ▸ e),mem_erase.mpr ⟨fun f=>ei (f ▸ e),l⟩⟩)
    · exact mem_union_right _ (mem_filter.mpr ⟨h,e⟩)
  have bound:=le_trans (card_le_card sub) (card_union_le _ _)
  have jj : j∈W.low.erase i:=mem_erase.mpr ⟨ne.symm,hj⟩
  have positive:=card_pos.mpr (show (W.low.erase i).Nonempty from ⟨j,jj⟩)
  rw [card_erase_of_mem jj,card_erase_of_mem hi] at bound
  rw [card_erase_of_mem hi] at positive
  change (sites W.U (W.slot z) x).card<W.low.card
  omega

theorem cnt_zero_of {z x} (no : ∀ i∈W.U,W.slot z i≠x) : W.cnt z x=0 := by
  by_contra! pos
  obtain ⟨i,hi,e⟩:=W.find_cn (Nat.pos_of_ne_zero pos)
  exact no i hi e
end Word
end Green28R19
