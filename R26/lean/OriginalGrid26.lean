import FirstDeviation26
import PrefixExclusion26
import StrictQuartic26

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22 Green28R23 Green28R24
namespace Green28R26

theorem short_mask_facts {A B:Poly} {t a:ℕ} (S:Single A B t) (short:t<A.natDegree-t)
    (au:a∈units A) (ap:a≠0) (least:∀p∈units A,p≠0 → a≤p)
    (deg:(minpoly ℤ (A.coeff t)).natDegree=4) :
    ¬InverseAt (unitMask A) (stepMask a) (t+1) ∧
      ((unitMask A).coeff (2*a)=1 → (unitMask A).coeff (3*a)=1 → 4*a<t) ∧
      ((weightValues B).card≤9 → (unitMask A).coeff (2*a)=1 ∧ (unitMask A).coeff (3*a)=1 ∧ 4*a<t) :=by
  obtain ⟨deep,_,pal⟩:=short_quartic_shape S short au ap least deg
  obtain ⟨H⟩:=reads_exist S au ap least pal deep
  have strict:=short_quartic_strict S short au ap least deg
  have no:¬InverseAt (unitMask A) (stepMask a) (t+1):=H.no_step_prefix (h:=A.natDegree-t-t) (by omega) (by omega) deg
  have mirrored:unitMask A.reverse=unitMask A:=by
    rw [pal]
    ext i;simp only [unitMask_coeff,coeff_reverse,(mask_data S).2.1,unitMask_coeff]
  have equalunits:units A.reverse=units A:=by
    ext i
    have e:=congrArg (fun P:ℤ[X]=>P.coeff i) mirrored
    simp only [unitMask_coeff] at e
    rw [mem_units,mem_units]
    by_cases p:A.reverse.coeff i=1 <;> by_cases q:A.coeff i=1
    · exact iff_of_true p q
    · rw [if_pos p,if_neg q] at e;exact (one_ne_zero e).elim
    · rw [if_neg p,if_pos q] at e;exact (zero_ne_one e).elim
    · exact iff_of_false p q
  obtain ⟨G⟩:=grid_exists S.reflected (by rwa [Green28R25.reversed_weight S])
    (by rw [mirrored];exact pal) (equalunits ▸ au) ap (equalunits ▸ least) (by omega)
  have four (two:(unitMask A).coeff (2*a)=1) (three:(unitMask A).coeff (3*a)=1) : 4*a<t:=by
    by_contra! near
    by_cases eq:t=4*a
    · have hole:=Green28R25.short_quartic_hole S short au ap least deg
      rw [show t-a=3*a by omega,three] at hole;contradiction
    have before:=first_four_prefix G (N:=t+1) (by omega) (by omega) (by rwa [mirrored]) (by rwa [mirrored])
    rw [mirrored] at before
    exact no before
  refine ⟨no,four,?_⟩
  intro cap
  have two:=(unitMask_bits A (2*a)).resolve_left (fun hole=>by
    have bound:=Green28R25.short_quartic_ten_of_hole S short au ap least deg hole;omega)
  have three:=(unitMask_bits A (3*a)).resolve_left (fun hole=>by
    have bound:=long_ten_of_third_hole G (by rwa [mirrored]) (by rwa [mirrored])
    rw [Green28R18.reverse_values] at bound;omega)
  exact ⟨two,three,four two three⟩

def QuarticMaskGeometry (A B:Poly) (j:ℕ) : Prop :=
  j<A.natDegree-j ∧ ∃a∈units A,a≠0 ∧ (∀p∈units A,p≠0 → a≤p) ∧ 3*a<j ∧
    (¬InverseAt (unitMask A) (stepMask a) (j+1)) ∧
    ((unitMask A).coeff (2*a)=1 → (unitMask A).coeff (3*a)=1 → 4*a<j) ∧
    ((weightValues B).card≤9 → (unitMask A).coeff (2*a)=1 ∧ (unitMask A).coeff (3*a)=1 ∧ 4*a<j) ∧
    (j≤4*a → 10≤(weightValues B).card)

theorem mask_geometry {A B:Poly} {j:ℕ} (S:Single A B j) (short:j<A.natDegree-j)
    (deg:(minpoly ℤ (A.coeff j)).natDegree=4) : QuarticMaskGeometry A B j :=by
  obtain ⟨a,au,ap,least⟩:=least_positive_unit S
  obtain ⟨np,g,nine⟩:=short_mask_facts S short au ap least deg
  refine ⟨short,a,au,ap,least,short_quartic_strict S short au ap least deg,np,g,nine,?_⟩
  intro small
  by_contra! cap
  have larger:=(nine (by omega)).2.2
  omega

/-- The mesh condition and local ten-value bound from the original nonnegative real factorization. -/
theorem single_fraction_quartic_mask {A B:Poly} {t:ℕ} (ma:A.Monic) (mb:B.Monic)
    (ha:Nonneg A) (hb:Nonneg B) (bits:Binary (A*B)) (sole:fracs A={t})
    (deg:(minpoly ℚ (A.coeff t)).natDegree=4) :
    ∃l r:ℕ,∃U V:Poly,∃j,X^l*U=A ∧ X^r*V=B ∧ l+j=t ∧ Single U V j ∧ U.coeff j=A.coeff t ∧
      weightValues V=weightValues B ∧
      (QuarticMaskGeometry U V j ∨ QuarticMaskGeometry U.reverse V.reverse (U.natDegree-j)) :=by
  obtain ⟨l,r,U,V,j,lu,rv,pos,S,val,vals,geo⟩:=single_fraction_quartic_gap ma mb ha hb bits sole deg
  have dg:(minpoly ℤ (U.coeff j)).natDegree=4:=by rw [val,←rational_min_degree (factor_integral ma mb bits t),deg]
  refine ⟨l,r,U,V,j,lu,rv,pos,S,val,vals,?_⟩
  rcases geo with front|back
  · exact Or.inl (mask_geometry S front.1 dg)
  · exact Or.inr (mask_geometry S.reflected back.1 (by rwa [Green28R25.reversed_weight S]))

end Green28R26
