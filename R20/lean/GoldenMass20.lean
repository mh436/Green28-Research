import ActualMass20

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R18 Green28R19
namespace Green28R20

theorem integer_golden_bounds {h S J : ℤ} (h6 : 6≤h) (positive : 6≤J*(h-2))
    (eq : S=J*(h^2-h-1)) :
    55≤S ∧ (S=55 → h=8 ∧ J=1) ∧ (8≤h → 8≤J*(h-2) → 89≤S) := by
  have lower (a : ℤ) (g : a≤h) (ap : 1≤a) : a^2-a-1≤h^2-h-1 := by
    have p:=mul_nonneg (show 0≤h-a by omega) (show 0≤h+a-1 by omega)
    nlinarith only [p]
  have hot:=lower 6 h6 (by decide)
  have jp : 0<J:=by
    by_contra! bad
    have z:=mul_nonpos_of_nonpos_of_nonneg bad (show 0≤h-2 by omega)
    omega
  by_cases one : J=1
  · rw [one,one_mul] at eq positive ⊢
    have h8 : 8≤h:=by omega
    have base:=lower 8 h8 (by decide)
    refine ⟨by omega,fun e=>⟨?_,rfl⟩,?_⟩
    · by_contra ne
      have:=lower 9 (by omega) (by decide)
      omega
    · intro _ hh
      have:=lower 10 (by omega) (by decide)
      omega
  · have big (n : ℤ) (hn : n≤h^2-h-1) (_np : 0≤n) : 2*n≤S := by
      have z:=mul_le_mul_of_nonneg_right (show 2≤J by omega) (show 0≤h^2-h-1 by omega)
      nlinarith only [eq,z,hn]
    have st:=big 29 (by omega) (by decide)
    exact ⟨by omega,by omega,fun h8 _=>by
      have bigger:=lower 8 h8 (by decide)
      have:=big 55 (by omega) (by decide)
      omega⟩

theorem golden_counts {u w h S} (C : Counts u w h S) (alpha : Alphabet u w)
    (quad : u^2+u=1) (co : w=u*(1-u)) (h6 : 6≤h) :
    let J:=C.J 2
    J*(h-2)=C.z+C.r+C.m ∧ S=J*(h^2-h-1) ∧ 55≤S ∧
      (S=55 → h=8 ∧ J=1 ∧ C.z=2 ∧ C.r=2 ∧ C.m=2 ∧ C.s=7) ∧
      (8≤h → 8≤C.z+C.r+C.m → 89≤S) := by
  obtain ⟨a,b⟩:=norm_mass C alpha.irr (T:=-1) (N:=-1) (a:=-1) (c:=2)
    (by push_cast;nlinarith only [quad]) (by push_cast;nlinarith only [co,quad])
  let J:=C.J 2
  change _=J*_ at a b
  have jj : J=C.s-C.r-2*C.m:=rfl
  have eq : J*(h-2)=C.z+C.r+C.m:=by nlinarith only [a,jj]
  have step : S=J*(h^2-h-1):=by nlinarith only [b]
  have z2:=C.units;have r2:=C.copies_u;have m2:=C.copies_w
  obtain ⟨lo,attain,high⟩:=integer_golden_bounds h6 (by omega : 6≤J*(h-2)) step
  refine ⟨eq,step,lo,?_,by rw [←eq];exact high⟩
  intro e
  obtain ⟨hh,jv⟩:=attain e
  have six : C.z+C.r+C.m=6:=calc
    _=J*(h-2):=eq.symm
    _=6:=by rw [jv,hh];decide
  change h=8 ∧ J=1 ∧ _
  omega

end Green28R20
