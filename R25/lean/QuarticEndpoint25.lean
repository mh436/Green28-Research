import QuarticHole25
import GridTable24
import Directional25

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22 Green28R23 Green28R24
namespace Green28R25

theorem grid_hole_ten : ∀e x y:Bool,bitInt e≤bitInt y → bitInt x+bitInt y≤1 →
    10≤(gridTags 0 (bitInt e) (bitInt x) (bitInt y)).card :=by decide

theorem short_quartic_ten_of_hole {A B:Poly} {t a:ℕ} (S:Single A B t)
    (short:t<A.natDegree-t) (au:a∈units A) (ap:a≠0) (least:∀i∈units A,i≠0 → a≤i)
    (deg:(minpoly ℤ (A.coeff t)).natDegree=4) (hole:(unitMask A).coeff (2*a)=0) :
    10≤(weightValues B).card :=by
  obtain ⟨_,_,pal⟩:=short_quartic_shape S short au ap least deg
  have before:=short_quartic_three S short au ap least deg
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
  obtain ⟨G⟩:=grid_exists S.reflected (by rwa [reversed_weight S]) (by rw [mirrored];exact pal)
    (equalunits ▸ au) ap (equalunits ▸ least) (by omega)
  have zero:=G.mask_coeffs.2.2.1
  change (unitMask A.reverse-1).coeff (2*a)=G.z at zero
  rw [mirrored,coeff_sub,hole,coeff_one,if_neg (by omega),sub_zero] at zero
  obtain ⟨_,be,bx,yy,ey,_,xy⟩:=G.limits
  have by':IsBit G.y:=by change G.y=0 ∨ G.y=1;rcases bx with x|x <;> omega
  have encode (v:ℤ) (bit:IsBit v):∃b:Bool,bitInt b=v:=by
    rcases bit with z|z
    · exact ⟨false,z.symm⟩
    · exact ⟨true,z.symm⟩
  obtain ⟨e,ee⟩:=encode _ be
  obtain ⟨x,ex⟩:=encode _ bx
  obtain ⟨y,ey'⟩:=encode _ by'
  have bound:=grid_hole_ten e x y (by rwa [ee,ey']) (by rwa [ex,ey'])
  rw [ee,ex,ey',zero] at bound
  have tags:=tag_bound G.S G.witnesses
  rw [Green28R18.reverse_values] at tags
  exact bound.trans tags

theorem short_quartic_endpoint {A B:Poly} {t a:ℕ} (S:Single A B t)
    (orient:t<A.natDegree-t) (au:a∈units A) (ap:a≠0) (least:∀i∈units A,i≠0 → a≤i)
    (deg:(minpoly ℤ (A.coeff t)).natDegree=4) (contact:t=3*a) :
    (unitMask A).coeff (2*a)=0 ∧ 10≤(weightValues B).card :=by
  have hole:=short_quartic_hole S orient au ap least deg
  rw [show t-a=2*a by omega] at hole
  exact ⟨hole,short_quartic_ten_of_hole S orient au ap least deg hole⟩

end Green28R25
