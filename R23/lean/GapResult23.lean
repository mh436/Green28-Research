import FirstBand23
import PairedRows23

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22
namespace Green28R23

theorem sharpened_bounds {A B : Poly} {t s a : ℕ} {m P D : ℤ[X]} (H : Side A B t s 0 m P D)
    (dim : t+s=A.natDegree) (ts : t<s) (deep : 2*a≤t) (far : 2*t≤s+a)
    (au : a∈units A) (ap : a≠0) (least : ∀i∈units A,i≠0 → a≤i)
    (tr : m.coeff 3= -1) (sec : m.coeff 2=1) (pal : P=P.reverse) :
    0≤ -m.coeff 1 ∧ -m.coeff 1≤2 := by
  have S:=H.real_factor
  have mask : unitMask A=(unitMask A).reverse:=H.mask ▸ pal
  have dimension : t+(t+(s-t))=A.natDegree:=by omega
  have neq : s-t≠a:=(forbidden_gap S dimension mask au ap least au).1
  have clean : 3*t+a<3*s:=by omega
  apply paired_bounds H (by omega) au ap least tr sec pal clean
  intro j bound
  apply add_nonneg
  · apply shifted_nonneg_if;intro fit
    apply mass_nonnegative H au ap least tr sec (by omega)
    rcases lt_or_eq_of_le (show j-s≤t+2*a by omega) with lt|eq
    · exact Or.inl lt
    · right;refine ⟨eq,?_⟩
      rcases low_bit S (by omega : 2*a<t) with z|unit
      · exact z
      · have zero:=(unit_forward_hole S dimension mask unit).1
        rw [show 2*a+(s-t)=a+t by omega,(S.least_unit_contact au ap least).2] at zero
        exact (S.fraction.1 zero).elim
  · apply shifted_nonneg_if;intro fit
    have small : j-2*s<a:=by omega
    have eq:=equal_prefix_powers H.p0 H.d0 (P:=P) (t:=j-2*s) (by
      rw [H.mask];exact mask_prefix_one S.a0 least small)
    have z:=S.hb (j-2*s)
    rw [(H.low _ (by omega)).1] at z
    have pos : 0≤(P^3*D).coeff (j-2*s):=by exact_mod_cast z
    rw [eq _ 3 le_rfl] at pos
    rw [eq _ 2 le_rfl]
    exact pos

theorem short_quartic_gap {A B : Poly} {t a : ℕ} (S : Single A B t) (ts : t<A.natDegree-t)
    (au : a∈units A) (ap : a≠0) (least : ∀i∈units A,i≠0 → a≤i)
    (deg : (minpoly ℤ (A.coeff t)).natDegree=4) :
    (A.natDegree-t)+a<2*t := by
  obtain ⟨deep,_,pal⟩:=short_quartic_shape S ts au ap least deg
  have hi:=factor_integral S.ma S.mb S.bits t
  obtain ⟨tr,sec⟩:=quartic_trace_and_second S.ma S.mb S.ha S.hb S.bits S.sole ((rational_min_degree hi).trans deg)
  obtain ⟨D,H⟩:=side_exists (k:=0) S deg
  have ends:=S.ends
  by_contra! far
  have bound:=sharpened_bounds H (by omega) ts deep far au ap least (by omega) sec pal
  exact quartic_last_small hi S.positive S.below deg (by omega) sec bound.1 bound.2

def GapGeometry (A : Poly) (t : ℕ) : Prop :=
  t<A.natDegree-t ∧ unitMask A=(unitMask A).reverse ∧
    ∃a,a∈units A ∧ a≠0 ∧ (∀p∈units A,p≠0 → a≤p) ∧
      2*a≤t ∧ (A.natDegree-t)+a<2*t ∧
      ∀p∈units A,A.natDegree-t-t≠p ∧ A.natDegree-t-t≠a+p

theorem short_gap_geometry {A B : Poly} {t : ℕ} (S : Single A B t) (ts : t<A.natDegree-t)
    (deg : (minpoly ℤ (A.coeff t)).natDegree=4) : GapGeometry A t := by
  obtain ⟨a,au,ap,least⟩:=least_positive_unit S
  obtain ⟨deep,_,pal⟩:=short_quartic_shape S ts au ap least deg
  have ed:=S.ends
  exact ⟨ts,pal,a,au,ap,least,deep,short_quartic_gap S ts au ap least deg,fun p pu=>
    forbidden_gap S (by omega) pal au ap least pu⟩

theorem single_fraction_quartic_gap {A B : Poly} {t : ℕ} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B)) (sole : fracs A={t})
    (deg : (minpoly ℚ (A.coeff t)).natDegree=4) :
    ∃ l r : ℕ,∃ U V : Poly,∃ j,X^l*U=A ∧ X^r*V=B ∧ l+j=t ∧ Single U V j ∧
      U.coeff j=A.coeff t ∧ weightValues V=weightValues B ∧
      (GapGeometry U j ∨ GapGeometry U.reverse (U.natDegree-j)) := by
  obtain ⟨l,r,U,V,j,lu,rv,pos,S,val,vals,geo⟩:=single_fraction_quartic_geometry ma mb ha hb bits sole deg
  have dg : (minpoly ℤ (U.coeff j)).natDegree=4:=by rw [val,←rational_min_degree (factor_integral ma mb bits t),deg]
  refine ⟨l,r,U,V,j,lu,rv,pos,S,val,vals,?_⟩
  rcases geo with front|back
  · exact Or.inl (short_gap_geometry S front.1 dg)
  · have fit:=S.ends
    have rv' : U.reverse.coeff (U.natDegree-j)=U.coeff j:=by
      rw [coeff_reverse,revAt_le (by omega),show U.natDegree-(U.natDegree-j)=j by omega]
    exact Or.inr (short_gap_geometry S.reflected back.1 (by rwa [rv']))

end Green28R23
