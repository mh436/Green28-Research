import SignedRows19

noncomputable section
open Finset Polynomial Green28 Green28R17 Green28R18
namespace Green28R19
namespace Word
variable {u w : ℝ} (W : Word u w)
def slot (z : ℤ) (i : ℕ) := W.β ((W.t:ℤ)+z-i)
def cnt (z : ℤ) (x : ℝ) := num W.U (W.slot z) x
def low := W.U.filter (·<W.t)
def high := W.U.filter (W.t<·)
theorem split_index {i} (hi : i∈W.U) : i∈W.low ∨ i∈W.high := by
  have ne : i≠W.t:=fun e=>W.t_not (e ▸ hi)
  rcases lt_or_gt_of_ne ne with l|g
  · exact Or.inl (mem_filter.mpr ⟨hi,l⟩)
  · exact Or.inr (mem_filter.mpr ⟨hi,g⟩)
theorem cn_pos {z i x} (hi : i∈W.U) (eq : W.slot z i=x) : 0<W.cnt z x:=counted hi eq
theorem find_cn {z x} (pos : 0<W.cnt z x) : ∃ i∈W.U,W.slot z i=x:=find_counted pos

theorem nonneg (z : ℤ) : 0≤W.β z := by
  rcases W.values z with eq|eq|eq|eq|eq <;> rw [eq]
  · exact zero_le_one
  · exact W.alpha.up.le
  · exact sub_nonneg.mpr W.alpha.ub.le
  · exact W.alpha.wp.le

def Live (z : ℤ) := 0<W.β z ∨ ∃ i∈W.U, 0<W.slot z i ∧ W.slot z i<1

theorem row (z : ℤ) (live : W.Live z) :
    W.cnt z 1=0 ∧ u*W.β z+(W.cnt z u:ℝ)*u+(W.cnt z (1-u):ℝ)*(1-u)+(W.cnt z w:ℝ)*w=1 := by
  let f:=W.slot z
  have sum:=count_mass W.U f W.alpha (fun i _=>W.values _)
  have bit:=W.bits z
  change IsBit (u*W.β z+∑ i∈W.U,f i) at bit
  rw [sum] at bit
  change IsBit (u*W.β z+((W.cnt z 1:ℝ)+(W.cnt z u:ℝ)*u+(W.cnt z (1-u):ℝ)*(1-u)+(W.cnt z w:ℝ)*w)) at bit
  have nnx:=mul_nonneg W.alpha.up.le (W.nonneg z)
  have nnu:=mul_nonneg (Nat.cast_nonneg (α:=ℝ) (W.cnt z u)) W.alpha.up.le
  have nnv:=mul_nonneg (Nat.cast_nonneg (α:=ℝ) (W.cnt z (1-u))) (sub_nonneg.mpr W.alpha.ub.le)
  have nnw:=mul_nonneg (Nat.cast_nonneg (α:=ℝ) (W.cnt z w)) W.alpha.wp.le
  have pos : 0<u*W.β z+(W.cnt z u:ℝ)*u+(W.cnt z (1-u):ℝ)*(1-u)+(W.cnt z w:ℝ)*w := by
    rcases live with h|⟨i,hi,lo,ub⟩
    · linarith only [mul_pos W.alpha.up h,nnu,nnv,nnw]
    have v:=W.values ((W.t:ℤ)+z-i)
    change W.slot z i=0 ∨ W.slot z i=1 ∨ W.slot z i=u ∨ W.slot z i=1-u ∨ W.slot z i=w at v
    rcases v with eq|eq|eq|eq|eq
    · exact (lo.ne' eq).elim
    · exact (ub.ne eq).elim
    · have p : (0:ℝ)<W.cnt z u:=by exact_mod_cast W.cn_pos hi eq
      linarith only [nnx,mul_pos p W.alpha.up,nnv,nnw]
    · have p : (0:ℝ)<W.cnt z (1-u):=by exact_mod_cast W.cn_pos hi eq
      linarith only [nnx,nnu,mul_pos p (sub_pos.mpr W.alpha.ub),nnw]
    · have p : (0:ℝ)<W.cnt z w:=by exact_mod_cast W.cn_pos hi eq
      linarith only [nnx,nnu,nnv,mul_pos p W.alpha.wp]
  have none:= Nat.cast_nonneg (α:=ℝ) (W.cnt z 1)
  rcases bit with b|b
  · exfalso;linarith only [b,pos,none]
  have cz : W.cnt z 1=0 := by
    by_contra nz
    have ge : (1:ℝ)≤W.cnt z 1:=by exact_mod_cast Nat.one_le_iff_ne_zero.mpr nz
    linarith only [b,ge,pos]
  rw [cz,Nat.cast_zero] at b
  exact ⟨cz,by linarith only [b]⟩

theorem first_w_row : ∃ z : ℤ, (W.β z=0 ∨ W.β z=1 ∨ W.β z=u ∨ W.β z=1-u) ∧
    u*W.β z+(W.cnt z u:ℝ)*u+(W.cnt z (1-u):ℝ)*(1-u)+w=1 := by
  obtain ⟨l,wl,first⟩:=W.first w (Or.inr (Or.inr rfl))
  let z:=l-W.t
  have pos:=W.a_pos
  have at':=W.a_lt
  have zero : W.slot z 0=w := by dsimp [slot,z];rw [show (W.t:ℤ)+(l-W.t)-(0:ℤ)=l by omega];exact wl
  have k : W.cnt z w=1 := by
    apply count_only W.zero_mem zero
    intro j _ hit
    by_contra nz
    exact first _ (show (W.t:ℤ)+z-j<l by dsimp [z];omega) hit
  have live : W.Live z:=Or.inr ⟨0,W.zero_mem,by rw [zero];exact W.alpha.wp,by rw [zero];exact W.alpha.wb⟩
  have row:=(W.row z live).2
  rw [k,Nat.cast_one,one_mul] at row
  have earlier : W.β z≠w:= first z (by dsimp [z];omega)
  refine ⟨z,?_,row⟩
  rcases W.values z with b|b|b|b|b
  · exact Or.inl b
  · exact Or.inr (Or.inl b)
  · exact Or.inr (Or.inr (Or.inl b))
  · exact Or.inr (Or.inr (Or.inr b))
  · exact (earlier b).elim

end Word
end Green28R19
