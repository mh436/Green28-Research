import SlotGeometry19

noncomputable section
open Finset Green28R18
namespace Green28R19
namespace Word
variable {u w : ℝ} (W : Word u w)

def xIndex (i : ℕ) : ℤ := (W.t:ℤ)+W.t-i
def yIndex (i : ℕ) : ℤ := (W.t:ℤ)+(W.t+W.a)-i
def xx (i j : ℕ) : ℝ := W.slot (W.xIndex i) j
def yy (i j : ℕ) : ℝ := W.slot (W.yIndex i) j

theorem xx_symm (p q : ℕ) : W.xx p q=W.xx q p := by unfold xx xIndex slot;congr 1;ring
theorem yy_symm (p q : ℕ) : W.yy p q=W.yy q p := by unfold yy yIndex slot;congr 1;ring
theorem ya_x0 (p : ℕ) : W.yy p W.a = W.xx p 0 := by unfold yy xx yIndex xIndex slot;congr 1;push_cast;ring
theorem y_at_a : W.β (W.yIndex W.a)=W.β (W.xIndex 0) := by unfold yIndex xIndex;congr 1;push_cast;ring
theorem zero_low : 0∈W.low := mem_filter.mpr ⟨W.zero_mem,by have :=W.a_lt;omega⟩
theorem a_low : W.a∈W.low := mem_filter.mpr ⟨W.a_mem,W.a_lt⟩

theorem x_first {K} (F : Family.Matches u w (.second K)) (size : W.low.card=K) :
    (∀ i∈W.low,W.β (W.xIndex i)=1-u) ∧ (∀ p∈W.high,W.β (W.xIndex p)=0) := by
  have m:=W.second_pure F W.at_t
  exact ⟨W.cover_low (m.1.trans size.symm) (fun _ hp=>by rw [W.high_at_t hp];exact (sub_pos.mpr W.alpha.ub).ne),
    fun _ hp=>W.high_at_t hp⟩

theorem y_first {K} (F : Family.Matches u w (.second K)) (size : W.low.card=K) :
    (∃ r∈W.low,r≠W.a ∧ W.β (W.yIndex r)=w) ∧ ∀ p∈W.high,W.β (W.yIndex p)=0 := by
  have anchor : W.slot ((W.t:ℤ)+W.a) W.a=1-u := W.y_at_a.trans ((W.x_first F size).1 _ W.zero_low)
  have rules:=W.second_at_u F W.contact (W.cn_pos W.a_mem anchor)
  have upper (p) (hp : p∈W.high) : W.β (W.yIndex p)=0 := by
    rcases W.high_at_contact hp with zero|v
    · exact zero
    have card : (sites W.U (W.slot ((W.t:ℤ)+W.a)) (1-u)).card≤1:=rules.2.1.le
    have eq:=card_le_one.mp card p (mem_filter.mpr ⟨(mem_filter.mp hp).1,v⟩) W.a (mem_filter.mpr ⟨W.a_mem,anchor⟩)
    have :=(mem_filter.mp hp).2;have :=W.a_lt;omega
  obtain ⟨r,mem,wr⟩:=W.find_cn (show 0<W.cnt ((W.t:ℤ)+W.a) w by omega)
  have low : r∈W.low:= (W.split_index mem).resolve_right (fun h=>W.alpha.wp.ne' (wr.symm.trans (upper r h)))
  exact ⟨⟨r,low,fun eq=>W.alpha.wv (wr.symm.trans (eq ▸ anchor)),wr⟩,upper⟩

/-- Nonintegral copies of v cannot supplement a binary, zero-centered row of ones. -/
theorem zero_v_slots {z : ℤ} (cz : W.β z=0)
    (small : ∀ i∈W.U,W.slot z i=0 ∨ W.slot z i=1 ∨ W.slot z i=1-u) :
    ∀ i∈W.U,W.slot z i≠1-u := by
  intro i hi v
  have vp:=sub_pos.mpr W.alpha.ub
  have vb : 1-u<1:=by have :=W.alpha.up;linarith
  have live : W.Live z:=Or.inr ⟨i,hi,by rw [v];exact vp,by rw [v];exact vb⟩
  have eq:=(W.row z live).2
  have eu : W.cnt z u=0:=W.cnt_zero_of (fun j hj e=>by
    rcases small j hj with s|s|s
    · exact W.alpha.up.ne' (e.symm.trans s)
    · exact W.alpha.ub.ne (e.symm.trans s)
    · exact uv_distinct W.alpha (e.symm.trans s))
  have ew : W.cnt z w=0:=W.cnt_zero_of (fun j hj e=>by
    rcases small j hj with s|s|s
    · exact W.alpha.wp.ne' (e.symm.trans s)
    · exact W.alpha.wb.ne (e.symm.trans s)
    · exact W.alpha.wv (e.symm.trans s))
  rw [eu,ew,cz] at eq
  let j:=W.cnt z (1-u)
  change u*0+(0:ℕ)*u+(j:ℝ)*(1-u)+(0:ℕ)*w=1 at eq
  have bad:=affine_int W.alpha.irr (a:=(j:ℤ)) (b:=-(j:ℤ)) (d:=1) (e:=0) (by push_cast at eq ⊢;nlinarith only [eq])
  omega

theorem x_second {K} (F : Family.Matches u w (.second K)) (size : W.low.card=K) :
    (∀ i∈W.low,∀ j∈W.low,W.xx i j=1-u) ∧
    (∀ i∈W.low,∀ p∈W.high,W.xx i p=0) := by
  obtain ⟨low,high⟩:=W.x_first F size
  have fromlow (i) (hi : i∈W.low) (p) (hp : p∈W.U) : W.xx i p=0 ∨ W.xx i p=1-u :=
    (W.second_pure F (low i hi)).2 p hp
  have cross (i) (hi : i∈W.low) (p) (hp : p∈W.high) : W.xx i p=0 := by
    have pbig:=(mem_filter.mp hp).2
    have cap (j) (hj : j∈W.U) : W.slot (W.xIndex p) j=0 ∨ W.slot (W.xIndex p) j=1 ∨ W.slot (W.xIndex p) j=1-u := by
      rcases W.split_index hj with l|g
      · change W.xx p j=0 ∨ W.xx p j=1 ∨ W.xx p j=1-u
        rw [W.xx_symm]
        exact (fromlow j l p (mem_filter.mp hp).1).imp id Or.inr
      · have jbig:=(mem_filter.mp g).2
        exact (W.early ((W.t:ℤ)+W.xIndex p-j) (by unfold xIndex;omega)).imp id Or.inl
    have no:=W.zero_v_slots (high p hp) cap i (mem_filter.mp hi).1
    exact (fromlow i hi p (mem_filter.mp hp).1).resolve_right (fun e=>no ((W.xx_symm p i).trans e))
  refine ⟨?_,cross⟩
  intro i hi j hj
  exact W.cover_low ((W.second_pure F (low i hi)).1.trans size.symm) (fun p hp=>by
    change W.xx i p≠1-u
    rw [cross i hi p hp]
    exact (sub_pos.mpr W.alpha.ub).ne) j hj
end Word
end Green28R19
