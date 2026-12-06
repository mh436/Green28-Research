import NormSide22

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22
namespace Green28R25

theorem mask_prefix_sides {A B : Poly} {r : ℕ} (S : Single A B r) (j : ℕ)
    (front : j<r) (back : j<A.natDegree-r) : (unitMask A).coeff j=(unitMask A.reverse).coeff j := by
  let P:=unitMask A
  let n:=(minpoly ℤ (A.coeff r)).natDegree
  let k:=n-4
  have dg : (minpoly ℤ (A.coeff r)).natDegree=k+4:=by
    have g:=normalized_degree_ge_four S;dsimp [k,n];omega
  obtain ⟨D,H⟩:=side_exists S dg
  let m:=minpoly ℤ (A.coeff r)
  let s:=A.natDegree-r
  have mirrored : unitMask A.reverse=P.reverse:=by
    ext i;simp only [P,unitMask_coeff,coeff_reverse,(mask_data S).2.1,unitMask_coeff]
  rw [mirrored]
  have same (i:ℕ): i<r → i<s → P.coeff i=P.reverse.coeff i:=by
    induction i using Nat.strong_induction_on with
    | h i ih =>
      intro ir ib
      have gap:=power_gap P P.reverse D i (k+4) H.p0 H.r0 H.d0
        (fun j lt=>ih j lt (lt.trans ir) (lt.trans ib))
      have f:=first_row m P D (k+3) r i H.top
      have g:=first_row m P.reverse D (k+3) s i H.top
      simp only [shifted,if_neg (not_le_of_gt ir),sub_zero] at f
      simp only [shifted,if_neg (not_le_of_gt ib),sub_zero] at g
      have fb:=H.bits i
      have gb:=H.flip i
      change (mix m P (-X^r) (k+4)*D).coeff i=0 ∨ (mix m P (-X^r) (k+4)*D).coeff i=1 at fb
      change (mix m P.reverse (-X^s) (k+4)*D).coeff i=0 ∨ (mix m P.reverse (-X^s) (k+4)*D).coeff i=1 at gb
      rw [f] at fb;rw [g] at gb
      change (P^(k+4)*D).coeff i=0 ∨ (P^(k+4)*D).coeff i=1 at fb
      change (P.reverse^(k+4)*D).coeff i=0 ∨ (P.reverse^(k+4)*D).coeff i=1 at gb
      have hi : (4:ℤ)≤(k+4:ℕ):=by push_cast;omega
      rcases unitMask_bits A i with x|x <;> rcases reverse_bitZ (unitMask_bits A) i with y|y <;>
        change P.coeff i=_ at x <;> change P.reverse.coeff i=_ at y <;> rw [x,y] at gap ⊢ <;>
        rcases fb with v|v <;> rcases gb with w|w <;> omega
  exact same j front back

theorem unequal_double_contact {A B : Poly} {r a c : ℕ} (S : Single A B r)
    (au : a∈units A) (ap : a≠0) (least : ∀i∈units A,i≠0 → a≤i)
    (cu : c∈units A.reverse) (cp : c≠0) (cleast : ∀i∈units A.reverse,i≠0 → c≤i)
    (one : r=2*a) (two : A.natDegree-r=2*c) : False := by
  have diff:=(opposite_zero S).2
  have transfer (i:ℕ) (ir:i<r) (ib:i<A.natDegree-r):i∈units A ↔ i∈units A.reverse:=by
    have mask:=mask_prefix_sides S i ir ib
    simp only [unitMask_coeff] at mask
    rw [mem_units,mem_units]
    split at mask <;> split at mask <;> simp_all
  by_cases le : a≤c
  · have same:=cleast a ((transfer a (by omega) (by omega)).mp au) ap
    omega
  have same:=least c ((transfer c (by omega) (by omega)).mpr cu) cp
  omega

end Green28R25
