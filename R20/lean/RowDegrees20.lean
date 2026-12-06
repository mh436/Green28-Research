import RowSets20
noncomputable section
open Green28R18 Green28R19
namespace Green28R20
variable {u w : ℝ} (Q : Word u w)

theorem first_w_rule {K y} (F : Family.Matches u w (.first K)) (ctr : Q.β y=w) :
    Q.cnt y (1-u)+Q.cnt y w=K+1 ∧ K≤Q.cnt y w := by
  obtain ⟨k2,q,co⟩:=F
  have live : Q.Live y:=Or.inl (by rw [ctr];exact Q.alpha.wp)
  obtain ⟨l,r⟩:=Q.coordinates live (T:=-(K:ℤ)) (N:=-1) (a:=1) (c:=-(K:ℤ)) (X:=1) (Y:=-(K:ℤ))
    (by push_cast;nlinarith only [q]) (by push_cast;nlinarith only [q,co])
    (by rw [ctr];push_cast;nlinarith only [q,co])
  constructor
  · omega
  · by_contra! bad
    have bound:=mul_le_mul_of_nonneg_left (show (Q.cnt y w:ℤ)≤(K:ℤ)-1 by omega) (show 0≤(K:ℤ)-1 by omega)
    nlinarith only [bound,r,Int.natCast_nonneg (Q.cnt y u),(show 2≤(K:ℤ) by omega)]

theorem first_v_rule {K y} (F : Family.Matches u w (.first K)) (ctr : Q.β y=1-u) :
    Q.cnt y (1-u)+Q.cnt y w=2 ∧ 0<Q.cnt y w := by
  rcases Q.first_at_v F ctr with h|h <;> omega

theorem first_else_rule {K y} (F : Family.Matches u w (.first K)) (nw : Q.β y≠w) (nv : Q.β y≠1-u) :
    Q.cnt y (1-u)+Q.cnt y w≤1 := by
  by_contra! bad
  have live : Q.Live y := by
    by_cases v : 0<Q.cnt y (1-u)
    · exact live_of_count Q (sub_pos.mpr Q.alpha.ub) (by have :=Q.alpha.up;linarith) v
    · exact live_of_count Q Q.alpha.wp Q.alpha.wb (by omega)
  have rule (X Y : ℤ) (e : Q.β y=(X:ℝ)+(Y:ℝ)*u) :=
    (Q.coordinates live (T:=-(K:ℤ)) (N:=-1) (a:=1) (c:=-(K:ℤ)) (X:=X) (Y:=Y)
      (by push_cast;nlinarith only [F.2.1]) (by push_cast;nlinarith only [F.2.1,F.2.2]) e).1
  rcases Q.values y with h|h|h|h|h
  · have := rule 0 0 (by simpa using h);omega
  · have := rule 1 0 (by simpa using h);omega
  · have := rule 0 1 (by simpa using h);omega
  · exact nv h
  · exact nw h

theorem second_w_degree {K y} (F : Family.Matches u w (.second K)) (ctr : Q.β y=w) :
    Q.cnt y u+Q.cnt y w=K ∧ (3≤K → Q.cnt y w=K) := by
  have live : Q.Live y:=Or.inl (by rw [ctr];exact Q.alpha.wp)
  obtain ⟨l,r⟩:=Q.second_coords F live (X:=1-(K:ℤ)) (Y:=(K:ℤ))
    (by rw [ctr,F.2.2];push_cast;nlinarith only [F.2.1])
  refine ⟨by omega,?_⟩
  intro k3
  by_contra neq
  have bound:=mul_le_mul_of_nonneg_left (show (Q.cnt y w:ℤ)≤(K:ℤ)-1 by omega) (show 0≤(K:ℤ)-1 by omega)
  nlinarith only [bound,l,Int.natCast_nonneg (Q.cnt y (1-u)),(show 3≤(K:ℤ) by omega)]

theorem second_u_needs_w {K y} (F : Family.Matches u w (.second K)) (hk : 3≤K) (ctr : Q.β y=u) :
    0<Q.cnt y w := by
  have live : Q.Live y:=Or.inl (by rw [ctr];exact Q.alpha.up)
  have r:=(Q.second_coords F live (X:=0) (Y:=1) (by simpa using ctr)).1
  by_contra! bad
  rw [show Q.cnt y w=0 by omega,Nat.cast_zero,mul_zero] at r
  omega

theorem second_else_rule {K y} (F : Family.Matches u w (.second K)) (nw : Q.β y≠w) :
    Q.cnt y u+Q.cnt y w≤1 := by
  by_contra! bad
  have live : Q.Live y := by
    by_cases r : 0<Q.cnt y u
    · exact live_of_count Q Q.alpha.up Q.alpha.ub r
    · exact live_of_count Q Q.alpha.wp Q.alpha.wb (by omega)
  have rule (X Y : ℤ) (e : Q.β y=(X:ℝ)+(Y:ℝ)*u) := (Q.second_coords F live e).2
  rcases Q.values y with h|h|h|h|h
  · have := rule 0 0 (by simpa using h);omega
  · have := rule 1 0 (by simpa using h);omega
  · have := rule 0 1 (by simpa using h);omega
  · have := rule 1 (-1) (by rw [h];push_cast;ring);omega
  · exact nw h

end Green28R20
