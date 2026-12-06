import BandExclusion26
import OriginalQuartic25

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22 Green28R23 Green28R24
namespace Green28R26

/-- Any remaining wide shift needs an actual unit strictly between 2a and t-a. -/
theorem wide_unit {A B:Poly} {t a x h:ℕ} (S:Single A B t) (short:t<A.natDegree-t)
    (au:a∈units A) (ap:a≠0) (least:∀p∈units A,p≠0 → a≤p)
    (deg:(minpoly ℤ (A.coeff t)).natDegree=4) (place:t=3*a+x) (small:x<a)
    (dim:A.natDegree=t+(t+h)) (wide:x<h) :
    ∃p∈units A,2*a<p ∧ p<2*a+x ∧ B.coeff (p-2*a)=1 ∧ (unitMask A).coeff (2*a)=0 :=by
  obtain ⟨deep,_,pal⟩:=short_quartic_shape S short au ap least deg
  obtain ⟨H⟩:=reads_exist S au ap least pal deep
  have ex:∃p∈units A,2*a<p ∧ p≤2*a+x:=by
    by_contra! gap
    exact H.excluded_gap place small dim wide deg gap
  obtain ⟨p,pu,above,below⟩:=ex
  have hole:=Green28R25.short_quartic_hole S short au ap least deg
  have upper:p<2*a+x:=by
    by_contra! far
    rw [show t-a=p by omega,unitMask_coeff,if_pos (mem_units.mp pu)] at hole
    omega
  have du:=third_band_witness S pal au ap least (by omega) pu above.le (by omega) deg
  refine ⟨p,pu,above,upper,du,?_⟩
  rw [unitMask_coeff,if_neg]
  intro occ
  have same:=third_band_unique S pal au ap least (by omega) deg (mem_units.mpr occ) le_rfl (by omega)
    pu above.le (by omega)
  omega

theorem short_quartic_strict {A B:Poly} {t a:ℕ} (S:Single A B t) (short:t<A.natDegree-t)
    (au:a∈units A) (ap:a≠0) (least:∀p∈units A,p≠0 → a≤p)
    (deg:(minpoly ℤ (A.coeff t)).natDegree=4) : 3*a<t :=by
  have old:=short_quartic_three S short au ap least deg
  by_contra! low
  have eq:t=3*a+0:=by omega
  let h:=A.natDegree-t-t
  have ed:=S.ends
  obtain ⟨p,_,above,below,_⟩:=wide_unit S short au ap least deg eq (Nat.pos_of_ne_zero ap)
    (h:=h) (by dsimp [h];omega) (by dsimp [h];omega)
  omega

def StrictGeometry (A B:Poly) (t:ℕ) : Prop :=
  t<A.natDegree-t ∧ ∃a∈units A,a≠0 ∧ (∀p∈units A,p≠0 → a≤p) ∧ 3*a<t ∧
    ∀x h:ℕ,t=3*a+x → x<a → A.natDegree=t+(t+h) → x<h →
      ∃p∈units A,2*a<p ∧ p<2*a+x ∧ B.coeff (p-2*a)=1 ∧
        (unitMask A).coeff (2*a)=0 ∧ 10≤(weightValues B).card

theorem normalized_strict {A B:Poly} {t:ℕ} (S:Single A B t) (short:t<A.natDegree-t)
    (deg:(minpoly ℤ (A.coeff t)).natDegree=4) : StrictGeometry A B t :=by
  obtain ⟨a,au,ap,least⟩:=least_positive_unit S
  refine ⟨short,a,au,ap,least,short_quartic_strict S short au ap least deg,?_⟩
  intro x h place small dim wide
  obtain ⟨p,pu,above,below,w,hole⟩:=wide_unit S short au ap least deg place small dim wide
  exact ⟨p,pu,above,below,w,hole,Green28R25.short_quartic_ten_of_hole S short au ap least deg hole⟩

theorem single_fraction_quartic_strict {A B:Poly} {t:ℕ} (ma:A.Monic) (mb:B.Monic)
    (ha:Nonneg A) (hb:Nonneg B) (bits:Binary (A*B)) (sole:fracs A={t})
    (deg:(minpoly ℚ (A.coeff t)).natDegree=4) :
    ∃l r:ℕ,∃U V:Poly,∃j,X^l*U=A ∧ X^r*V=B ∧ l+j=t ∧ Single U V j ∧ U.coeff j=A.coeff t ∧
      weightValues V=weightValues B ∧
      (StrictGeometry U V j ∨ StrictGeometry U.reverse V.reverse (U.natDegree-j)) :=by
  obtain ⟨l,r,U,V,j,lu,rv,pos,S,val,vals,geo⟩:=single_fraction_quartic_gap ma mb ha hb bits sole deg
  have dg:(minpoly ℤ (U.coeff j)).natDegree=4:=by rw [val,←rational_min_degree (factor_integral ma mb bits t),deg]
  refine ⟨l,r,U,V,j,lu,rv,pos,S,val,vals,?_⟩
  rcases geo with front|back
  · exact Or.inl (normalized_strict S front.1 dg)
  · exact Or.inr (normalized_strict S.reflected back.1 (by rwa [Green28R25.reversed_weight S]))

end Green28R26
