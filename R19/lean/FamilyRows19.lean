import Coordinates19

noncomputable section
open Finset Green28R18
namespace Green28R19
namespace Word
variable {u w : ℝ} (W : Word u w)

theorem coordinates {z : ℤ} (live : W.Live z) {T N a c X Y : ℤ}
    (q : u^2=(T:ℝ)*u-N) (co : w=(a:ℝ)+(c:ℝ)*u) (ctr : W.β z=(X:ℝ)+(Y:ℝ)*u) :
    (W.cnt z (1-u):ℤ)+a*(W.cnt z w:ℤ)=1+Y*N ∧
    (W.cnt z u:ℤ)+(a+c)*(W.cnt z w:ℤ)=1-X+Y*(N-T) :=
  (W.res live).coords W.alpha.irr q co ctr

def Pure (z : ℤ) (x : ℝ) (K : ℕ) : Prop :=
  W.cnt z x=K ∧ ∀ i∈W.U,W.slot z i=0 ∨ W.slot z i=x

theorem slot_alphabet {z : ℤ} (live : W.Live z) {i : ℕ} (hi : i∈W.U) :
    W.slot z i=0 ∨
    (W.slot z i=u ∧ 0<W.cnt z u) ∨
    (W.slot z i=1-u ∧ 0<W.cnt z (1-u)) ∨
    (W.slot z i=w ∧ 0<W.cnt z w) := by
  have v:=W.values ((W.t:ℤ)+z-i)
  change W.slot z i=0 ∨ W.slot z i=1 ∨ W.slot z i=u ∨ W.slot z i=1-u ∨ W.slot z i=w at v
  rcases v with h|h|h|h|h
  · exact Or.inl h
  · have a:=W.cn_pos hi h;have b:=(W.row z live).1;omega
  · exact Or.inr (Or.inl ⟨h,W.cn_pos hi h⟩)
  · exact Or.inr (Or.inr (Or.inl ⟨h,W.cn_pos hi h⟩))
  · exact Or.inr (Or.inr (Or.inr ⟨h,W.cn_pos hi h⟩))

theorem first_pure {K z} (F : Family.Matches u w (.first K)) (h : W.β z=u) : W.Pure z u K := by
  obtain ⟨_,q,co⟩:=F
  have live : W.Live z:=Or.inl (by rw [h];exact W.alpha.up)
  obtain ⟨l,r⟩:=W.coordinates live (T:=-(K:ℤ)) (N:=-1) (a:=1) (c:=-(K:ℤ))
    (X:=0) (Y:=1) (by push_cast;nlinarith only [q]) (by push_cast;nlinarith only [co,q]) (by simpa using h)
  have zero : W.cnt z w=0 ∧ W.cnt z (1-u)=0:=by constructor <;> omega
  rw [zero.1,Nat.cast_zero,mul_zero] at r
  exact ⟨by omega,fun i hi=>by
    rcases W.slot_alphabet live hi with e|⟨e,_⟩|⟨_,nz⟩|⟨_,nz⟩
    · exact Or.inl e
    · exact Or.inr e
    · omega
    · omega⟩

theorem first_at_v {K z} (F : Family.Matches u w (.first K)) (h : W.β z=1-u) :
    (W.cnt z u=0 ∧ W.cnt z (1-u)=1 ∧ W.cnt z w=1) ∨
    (W.cnt z u=K-1 ∧ W.cnt z (1-u)=0 ∧ W.cnt z w=2) := by
  obtain ⟨k2,q,co⟩:=F
  have live : W.Live z:=Or.inl (by rw [h];exact sub_pos.mpr W.alpha.ub)
  obtain ⟨l,r⟩:=W.coordinates live (T:=-(K:ℤ)) (N:=-1) (a:=1) (c:=-(K:ℤ))
    (X:=1) (Y:=-1) (by push_cast;nlinarith only [q]) (by push_cast;nlinarith only [co,q]) (by rw [h];push_cast;ring)
  have lk : W.cnt z w=0 ∨ W.cnt z w=1 ∨ W.cnt z w=2 := by omega
  rcases lk with e|e|e <;> rw [e] at l r <;> norm_num at l r <;> omega

theorem second_coords {K z} {X Y : ℤ} (F : Family.Matches u w (.second K)) (live : W.Live z)
    (ctr : W.β z=(X:ℝ)+(Y:ℝ)*u) :
    (W.cnt z (1-u):ℤ)+(1-(K:ℤ))*(W.cnt z w:ℤ)=1+(Y:ℤ)*(1-(K:ℤ)) ∧
    (W.cnt z u:ℤ)+(W.cnt z w:ℤ)=1-(X:ℤ) := by
  obtain ⟨_,q,co⟩:=F
  obtain ⟨l,r⟩:=W.coordinates live (T:=1-(K:ℤ)) (N:=1-(K:ℤ)) (a:=1-(K:ℤ)) (c:=(K:ℤ))
    (X:=X) (Y:=Y) (by push_cast;nlinarith only [q]) (by push_cast;nlinarith only [co,q]) ctr
  exact ⟨l,by simpa using r⟩

theorem second_pure {K z} (F : Family.Matches u w (.second K)) (h : W.β z=1-u) : W.Pure z (1-u) K := by
  have live : W.Live z:=Or.inl (by rw [h];exact sub_pos.mpr W.alpha.ub)
  obtain ⟨l,r⟩:=W.second_coords F live (X:=1) (Y:=-1) (by rw [h];push_cast;ring)
  have zero : W.cnt z w=0 ∧ W.cnt z u=0:=by constructor <;> omega
  rw [zero.1,Nat.cast_zero,mul_zero] at l
  exact ⟨by omega,fun i hi=>by
    rcases W.slot_alphabet live hi with e|⟨_,nz⟩|⟨e,_⟩|⟨_,nz⟩
    · exact Or.inl e
    · omega
    · exact Or.inr e
    · omega⟩

theorem second_at_u {K z} (F : Family.Matches u w (.second K)) (h : W.β z=u) (has : 0<W.cnt z (1-u)) :
    W.cnt z u=0 ∧ W.cnt z (1-u)=1 ∧ W.cnt z w=1 := by
  have live : W.Live z:=Or.inl (by rw [h];exact W.alpha.up)
  obtain ⟨l,r⟩:=W.second_coords F live (X:=0) (Y:=1) (by simpa using h)
  have k2:=F.1
  have cases : W.cnt z w=0 ∨ W.cnt z w=1:=by omega
  rcases cases with e|e <;> rw [e] at l r <;> norm_num at l r <;> omega

theorem second_at_w {K z} (F : Family.Matches u w (.second K)) (h : W.β z=w) (has : 0<W.cnt z (1-u)) :
    W.cnt z (1-u)=1 ∧ W.cnt z w=K := by
  have live : W.Live z:=Or.inl (by rw [h];exact W.alpha.wp)
  obtain ⟨l,r⟩:=W.second_coords F live (X:=1-(K:ℤ)) (Y:=(K:ℤ)) (by rw [h,F.2.2];push_cast;nlinarith only [F.2.1])
  have k2:=F.1
  have ge : K≤W.cnt z w:=by
    by_contra! small
    have bad:=mul_le_mul_of_nonneg_left (show (W.cnt z w:ℤ)≤(K:ℤ)-1 by omega) (show 0≤(K:ℤ)-1 by omega)
    nlinarith only [l,bad,(show (1:ℤ)≤W.cnt z (1-u) by omega), (show 2≤(K:ℤ) by omega)]
  have eq : W.cnt z w=K:=by omega
  rw [eq] at l
  exact ⟨by nlinarith only [l],eq⟩

theorem second_at_zero {K z} (F : Family.Matches u w (.second K)) (h : W.β z=0) (has : 0<W.cnt z w) :
    W.cnt z (1-u)=K ∧ W.cnt z w=1 := by
  obtain ⟨i,hi,hit⟩:=W.find_cn has
  have live : W.Live z:=Or.inr ⟨i,hi,by rw [hit];exact W.alpha.wp,by rw [hit];exact W.alpha.wb⟩
  obtain ⟨l,r⟩:=W.second_coords F live (X:=0) (Y:=0) (by simpa using h)
  have eq : W.cnt z w=1:=by omega
  rw [eq,Nat.cast_one,mul_one] at l
  exact ⟨by omega,eq⟩

theorem gold_pure {z} (F : Family.Matches u w .golden) (h : W.β z=u) : W.Pure z u 1 := by
  have live : W.Live z:=Or.inl (by rw [h];exact W.alpha.up)
  obtain ⟨l,r⟩:=W.coordinates live (T:=-1) (N:=-1) (a:=2) (c:=-3) (X:=0) (Y:=1)
    (by push_cast;nlinarith only [F.1]) (by push_cast;nlinarith only [F.1,F.2]) (by simpa using h)
  exact ⟨by omega,fun i hi=>by
    rcases W.slot_alphabet live hi with e|⟨e,_⟩|⟨_,nz⟩|⟨_,nz⟩
    · exact Or.inl e
    · exact Or.inr e
    · omega
    · omega⟩

theorem gold_at_v {z} (F : Family.Matches u w .golden) (h : W.β z=1-u) :
    (W.cnt z u=0 ∧ W.cnt z (1-u)=2 ∧ W.cnt z w=0) ∨
    (W.cnt z u=1 ∧ W.cnt z (1-u)=0 ∧ W.cnt z w=1) := by
  have live : W.Live z:=Or.inl (by rw [h];exact sub_pos.mpr W.alpha.ub)
  obtain ⟨l,r⟩:=W.coordinates live (T:=-1) (N:=-1) (a:=2) (c:=-3) (X:=1) (Y:=-1)
    (by push_cast;nlinarith only [F.1]) (by push_cast;nlinarith only [F.1,F.2]) (by rw [h];push_cast;ring)
  omega
end Word
end Green28R19
