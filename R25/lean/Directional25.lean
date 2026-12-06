import Overlap25
import FirstUnits25
import StrongSpectrum24

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22 Green28R24
namespace Green28R25

theorem interval_count {A B : Poly} {r a L : ℕ} (S : Single A B r) (au : a∈units A) (ap : a≠0)
    (least : ∀i∈units A,i≠0 → a≤i) (pos : 0<L)
    (extras : ∀k,L≤k → k<(minpoly ℤ (A.coeff r)).natDegree → Extra A B r a k) :
    let n:=(minpoly ℤ (A.coeff r)).natDegree
    2*(n-1)+(n-L)≤(weightValues B).card := by
  let n:=(minpoly ℤ (A.coeff r)).natDegree
  have b:=extra_count S au ap least (Ico L n) (fun i h=>⟨pos.trans_le (mem_Ico.mp h).1,(mem_Ico.mp h).2⟩)
    (fun i h=>extras i (mem_Ico.mp h).1 (mem_Ico.mp h).2)
  simpa only [Nat.card_Ico] using b

theorem overlap_bounds {A B : Poly} {r a : ℕ} (S : Single A B r) (au : a∈units A) (ap : a≠0)
    (least : ∀i∈units A,i≠0 → a≤i) (early : a<r) (over : r<2*a) :
    let n:=(minpoly ℤ (A.coeff r)).natDegree
    let q:=(weightValues B).card
    3*n-5≤q ∧ (B.coeff (2*a-r)=1 ∨ tailRead A B (2*a:ℕ)=0 → 3*n-4≤q) := by
  let n:=(minpoly ℤ (A.coeff r)).natDegree
  have dg:=normalized_degree_ge_four S
  have id:((2*a:ℕ):ℤ)-(r:ℤ)=((2*a-r:ℕ):ℤ):=by omega
  have bit:=low_bit S (show 2*a-r<r by omega)
  dsimp only
  rcases bit with z|one
  · have zero : atZ B ((2*a:ℕ)-(r:ℤ))=0:=by rw [id,atZ_nat,z]
    constructor
    · have le:=interval_count S au ap least (L:=3) (by decide) (fun k kk kn=>empty_extra S au ap least early zero (Or.inl kk) kn)
      dsimp only at le;omega
    · intro good
      have hole : tailRead A B (2*a:ℕ)=0:=good.resolve_left (by rw [z];norm_num)
      have le:=interval_count S au ap least (L:=2) (by decide) (fun k kk kn=>empty_extra S au ap least early zero (Or.inr ⟨kk,hole⟩) kn)
      dsimp only at le;omega
  · have filled : atZ B ((2*a:ℕ)-(r:ℤ))=1:=by rw [id,atZ_nat,one]
    have all (k:ℕ) (kk:2≤k) (kn:k<n):Extra A B r a k:=by
      obtain ⟨l,rfl⟩:=Nat.exists_eq_succ_of_ne_zero (by omega : k≠0)
      exact filled_extra S au ap least early over filled (by omega) kn
    have le:=interval_count S au ap least (L:=2) (by decide) all
    dsimp only at le;omega

theorem reversed_weight {A B : Poly} {r : ℕ} (S : Single A B r) :
    A.reverse.coeff (A.natDegree-r)=A.coeff r := by
  have e:=S.ends
  rw [coeff_reverse,revAt_le (by omega),show A.natDegree-(A.natDegree-r)=r by omega]

/-- Read the original first tower and the reversed first tower in the same algebraic basis. -/
theorem cross_contact {A B : Poly} {r a c : ℕ} (S : Single A B r)
    (au : a∈units A) (ap : a≠0) (least : ∀i∈units A,i≠0 → a≤i)
    (cu : c∈units A.reverse) (cp : c≠0) (cleast : ∀i∈units A.reverse,i≠0 → c≤i)
    (touch : r=2*a) (flat : A.natDegree-r<2*c) :
    3*(minpoly ℤ (A.coeff r)).natDegree-4≤(weightValues B).card := by
  let s:=A.natDegree-r
  have rev:=reversed_weight S
  have all (j:ℕ) (jj:2≤j) (kn:j<(minpoly ℤ (A.coeff r)).natDegree):Extra A B r a j:=by
    obtain ⟨k,rfl⟩:=Nat.exists_eq_succ_of_ne_zero (by omega : j≠0)
    obtain ⟨U⟩:=window_for S au ap least (N:=(k+1)*r+1) (by omega)
    obtain ⟨V⟩:=window_for S.reflected cu cp cleast (N:=(k+1)*s+1) (by omega)
    have f:=U.touch_first k touch (by omega)
    have g:=V.flat_first k flat (by dsimp [s];omega)
    have bit:=fractional_rep S.reflected (show 0<k+1 by omega) (by rwa [rev]) (pow_ne_zero _ (by decide)) g.high
    have occ:=mem_image_of_mem B.reverse.coeff bit
    change _∈weightValues B.reverse at occ
    rw [Green28R18.reverse_values] at occ
    rw [rev] at g
    apply first_extra S au ap least kn occ g f
    intro e
    have nz:(-1:ℤ)^k≠0:=pow_ne_zero _ (by decide)
    have cut:1+(k:ℤ)+(k.choose 2:ℤ)=1:=mul_left_cancel₀ nz (by simpa using e.symm)
    omega
  have v:=interval_count S au ap least (by decide : 0<2) all
  have d:=normalized_degree_ge_four S
  dsimp only at v;omega

theorem contact_bound {A B : Poly} {r a : ℕ} (S : Single A B r) (au : a∈units A) (ap : a≠0)
    (least : ∀i∈units A,i≠0 → a≤i) (touch : r=2*a) :
    3*(minpoly ℤ (A.coeff r)).natDegree-5≤(weightValues B).card := by
  obtain ⟨c,cu,cp,cl⟩:=least_positive_unit S.reflected
  rcases lt_trichotomy (A.natDegree-r) (2*c) with flat|same|deep
  · have w:=cross_contact S au ap least cu cp cl touch flat;omega
  · exact (unequal_double_contact S au ap least cu cp cl touch same).elim
  · have w:=three_column_spectrum S.reflected cu cp cl deep
    rwa [reversed_weight S,Green28R18.reverse_values] at w

theorem early_bound {A B : Poly} {r a : ℕ} (S : Single A B r) (au : a∈units A) (ap : a≠0)
    (least : ∀i∈units A,i≠0 → a≤i) (early : a<r) :
    3*(minpoly ℤ (A.coeff r)).natDegree-5≤(weightValues B).card := by
  rcases lt_trichotomy r (2*a) with below|same|above
  · exact (overlap_bounds S au ap least early below).1
  · exact contact_bound S au ap least same
  · exact three_column_spectrum S au ap least above

end Green28R25
