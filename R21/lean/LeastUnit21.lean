import FractionEnds

noncomputable section
open Finset Polynomial Green28 Green28R17
namespace Green28R21

/-- A least positive unit beyond the fractional index forces the coefficient at twice
    that index and bounds the fractional coefficient, independently of its degree. -/
theorem long_first_unit {A B : Poly} {t a : ℕ} (H : Single A B t)
    (ha : a∈units A) (ta : t<a) (least : ∀ i∈units A,i≠0 → a≤i) :
    B.coeff (t+t)=1-A.coeff t*(1-A.coeff t) ∧ A.coeff t≤1/2 := by
  let u:=A.coeff t
  have u0 : 0<u:=H.positive
  have u1 : u<1:=H.below
  obtain ⟨ht,bt,first⟩:=H.first_weight
  have eq:=H.equation (mem_support_iff.mpr (mem_fracs.mp ht).1)
  let S:=fiber (units A) (fracs B) (t+t)
  have part (j) (hj : j∈S) : j=t+t := by
    obtain ⟨jf,i,iu,e⟩:=mem_fiber.mp hj
    have :=first j jf
    by_cases z : i=0
    · omega
    · have :=least i iu z;omega
  have ns : S.Nonempty := by
    by_contra n
    change (∑j∈S,B.coeff j)+u*B.coeff t=1 at eq
    rw [not_nonempty_iff_eq_empty.mp n,sum_empty,zero_add,bt] at eq
    change u*(1-u)=1 at eq
    nlinarith only [eq,u1,sq_nonneg u]
  obtain ⟨j,hj⟩:=ns
  have member : t+t∈S:=(part j hj) ▸ hj
  have sl : S={t+t}:=eq_singleton_iff_unique_mem.mpr ⟨member,part⟩
  change (∑j∈S,B.coeff j)+u*B.coeff t=1 at eq
  rw [sl,sum_singleton,bt] at eq
  have twice : B.coeff (t+t)=1-u*(1-u):=by linarith
  refine ⟨twice,?_⟩
  have copy:= (H.least_unit_contact ha (by omega) least).2
  have occ : a+t∈B.support:=mem_support_iff.mpr (copy ▸ H.fraction.1)
  have last:=H.equation occ
  have twiceF : t+t∈fracs B:=(mem_fiber.mp member).1
  have incl : t+t∈fiber (units A) (fracs B) (t+(a+t)) :=
    mem_fiber.mpr ⟨twiceF,a,ha,by omega⟩
  have le:=single_le_sum (f:=B.coeff) (fun i _=>H.hb i) incl
  rw [copy] at last
  change u≤1/2
  change (∑ j∈fiber (units A) (fracs B) (t+(a+t)),B.coeff j)+u*u=1 at last
  by_contra! big
  nlinarith only [last,le,twice,mul_pos u0 (show 0<2*u-1 by linarith only [big])]

end Green28R21
