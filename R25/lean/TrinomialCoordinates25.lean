import TrinomialWords25

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22 Green28R24
namespace Green28R25.Trio
variable {A B : Poly} {r d : ℕ} (H : Trio A B r d)
include H

theorem actual_polynomial (i L:ℕ) (cap:i<(L+1)*r) :
    ∃P:ℤ[X],P.natDegree≤L ∧ aeval (A.coeff r) P=B.coeff i ∧ ∀l≤L,∀x:ℤ,
      x=(i:ℤ)-(l:ℤ)*r → x<3*d → P.coeff l=(-1:ℤ)^l*
        (f A B x-((l:ℤ)+1)*f A B (x-d)+((l+2).choose 2:ℤ)*f A B (x-2*d)) := by
  obtain ⟨I,inv⟩:=integer_inverse _ (mask_data H.S).2.2.1 (i+1)
  let F:=actualWord A B
  refine ⟨rowSeries I F r 1 i L,series_deg ..,?_,?_⟩
  · have e:=series_actual H.S inv 1 (i:ℤ) L (by omega) (by exact_mod_cast cap)
    simpa [asReal,F] using e
  · intro l hl x eq small
    have xpos:(0:ℤ)≤(l:ℤ)*r:=mul_nonneg (by positivity) (by positivity)
    have v:=sparse_inverse (H.mask ▸ inv) F (l+1) (i:=x) (by omega) small
    rw [series_coeff _ _ _ _ _ _ _ hl,one_mul,←eq,v]
    push_cast
    rfl

theorem high_read (k h:ℕ) (hp:0<h) :
    f A B (2*(d:ℤ)-(h:ℤ)*r)-((k:ℤ)+1)*f A B (2*(d:ℤ)-(h:ℤ)*r-d)+
      ((k+2).choose 2:ℤ)*f A B (2*(d:ℤ)-(h:ℤ)*r-2*d)=f A B (2*(d:ℤ)-(h:ℤ)*r) := by
  have rpos:(0:ℤ)<r:=by exact_mod_cast H.S.ends.1
  have late:=(show (d:ℤ)<2*r by exact_mod_cast H.late)
  have hr:(0:ℤ)<(h:ℤ)*r:=mul_pos (by exact_mod_cast hp) rpos
  have vanish:f A B ((d:ℤ)-(h:ℤ)*r)=0:=by
    by_cases one:h=1
    · simpa [one] using H.offset_holes.1
    have big:2*(r:ℤ)≤(h:ℤ)*r:=mul_le_mul_of_nonneg_right (by exact_mod_cast (show 2≤h by omega)) rpos.le
    exact atZ_neg _ (by omega)
  rw [show 2*(d:ℤ)-(h:ℤ)*r-d=d-(h:ℤ)*r by ring,vanish,
    show f A B (2*(d:ℤ)-(h:ℤ)*r-2*d)=0 from atZ_neg _ (by omega)]
  ring

theorem column_polynomial (k:ℕ) :
    ∃P:ℤ[X],P.natDegree≤k+3 ∧ aeval (A.coeff r) P=B.coeff (k*r+2*d) ∧
      P.coeff k=(-1:ℤ)^k*(f A B (2*(d:ℤ))+((k+1).choose 2:ℤ)) ∧
      ∀h:ℕ,0<h → h≤3 → P.coeff (k+h)=(-1:ℤ)^(k+h)*f A B (2*(d:ℤ)-(h:ℤ)*r) := by
  have late:=H.late
  obtain ⟨P,deg,ev,cf⟩:=H.actual_polynomial (k*r+2*d) (k+3) (by rw [show k+3+1=k+4 by omega,Nat.add_mul];omega)
  have rd:=H.rd
  refine ⟨P,deg,ev,?_,?_⟩
  · have row:=cf k (by omega) (2*(d:ℤ)) (by push_cast;ring) (by omega)
    rw [show 2*(d:ℤ)-d=d by ring,sub_self,H.f_end.1,H.f_end.2] at row
    rw [show (k+2).choose 2=k+1+(k+1).choose 2 by rw [Nat.choose_succ_succ,Nat.choose_one_right]] at row
    push_cast at row
    rw [row];ring
  · intro h hp hl
    have pos:(0:ℤ)≤(h:ℤ)*r:=by positivity
    have row:=cf (k+h) (by omega) (2*(d:ℤ)-(h:ℤ)*r) (by push_cast;ring) (by omega)
    rwa [H.high_read (k+h) h hp] at row

theorem column_index :
    ∃j:ℕ,j≤3 ∧ (0<j → j*r<2*d ∧ f A B (2*(d:ℤ)-(j:ℤ)*r)=1) ∧
      ∀h:ℕ,j<h → h≤3 → f A B (2*(d:ℤ)-(h:ℤ)*r)=0 := by
  have nonres:=H.nonres
  have rd:=H.rd
  have tag (j:ℕ) (jp:0<j) (jb:j≤3) (one:f A B (2*(d:ℤ)-(j:ℤ)*r)=1):j*r<2*d:=by
    have nn:0≤2*(d:ℤ)-(j:ℤ)*r:=by
      by_contra! neg;rw [show f A B (2*(d:ℤ)-(j:ℤ)*r)=0 from atZ_neg _ neg] at one;omega
    have bd:j*r≤2*d:=by exact_mod_cast (show (j:ℤ)*r≤2*d by omega)
    interval_cases j <;> omega
  by_cases h3:f A B (2*(d:ℤ)-(3:ℕ)*r)=1
  · exact ⟨3,by decide,fun _=>⟨tag 3 (by decide) (by decide) h3,h3⟩,fun _ h h'=>by omega⟩
  by_cases h2:f A B (2*(d:ℤ)-(2:ℕ)*r)=1
  · refine ⟨2,by decide,fun _=>⟨tag 2 (by decide) (by decide) h2,h2⟩,?_⟩
    intro h lo hi;interval_cases h;exact (H.fbit _).resolve_right h3
  by_cases h1:f A B (2*(d:ℤ)-(1:ℕ)*r)=1
  · refine ⟨1,by decide,fun _=>⟨tag 1 (by decide) (by decide) h1,h1⟩,?_⟩
    intro h lo hi;interval_cases h <;> first | exact (H.fbit _).resolve_right h2 | exact (H.fbit _).resolve_right h3
  refine ⟨0,by decide,by omega,?_⟩
  intro h lo hi;interval_cases h <;> first | exact (H.fbit _).resolve_right h1 | exact (H.fbit _).resolve_right h2 | exact (H.fbit _).resolve_right h3

end Green28R25.Trio
