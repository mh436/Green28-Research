import SingleResults22

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R17 Green28R21 Green28R22
namespace Green28R23

theorem mirror_unit {A B : Poly} {t p : ℕ} (S : Single A B t)
    (pal : unitMask A=(unitMask A).reverse) (un : p∈units A) :
    A.coeff (A.natDegree-p)=1 := by
  have pa:=mem_units.mp un
  have fit : p≤A.natDegree:=le_natDegree_of_ne_zero (pa ▸ one_ne_zero)
  have eq:=congrArg (fun R:ℤ[X]=>R.coeff p) pal
  change (unitMask A).coeff p=(unitMask A).reverse.coeff p at eq
  rw [coeff_reverse,(mask_data S).2.1,revAt_le fit,unitMask_coeff,if_pos pa,unitMask_coeff] at eq
  split at eq <;> simp_all

theorem unit_slot_hole {A B : Poly} {t s j p i : ℕ} (S : Single A B t)
    (dim : t+s=A.natDegree) (pal : unitMask A=(unitMask A).reverse)
    (bj : B.coeff j=1) (un : p∈units A) (row : p+i=s+j) : B.coeff i=0 := by
  have pa:=mem_units.mp un
  have fit : p≤A.natDegree:=le_natDegree_of_ne_zero (pa ▸ one_ne_zero)
  have ref:=mirror_unit S pal un
  by_contra nz
  have same:=unit_pair_unique A B S.ha S.hb S.bits (A.natDegree-p) j t i ref bj S.fraction.1 nz (by omega)
  exact S.fraction.2 (same ▸ ref)

theorem unit_forward_hole {A B : Poly} {t h j : ℕ} (S : Single A B t)
    (dim : t+(t+h)=A.natDegree) (pal : unitMask A=(unitMask A).reverse)
    (bj : B.coeff j=1) : B.coeff (j+h)=0 ∧ (A*B).coeff (t+h+j)=0 := by
  have empty : fiber (units A) B.support (t+h+j)=∅:=by
    apply eq_empty_iff_forall_not_mem.mpr
    intro i hi
    obtain ⟨ib,p,un,e⟩:=mem_fiber.mp hi
    exact (mem_support_iff.mp ib) (unit_slot_hole S dim pal bj un e)
  have row:=S.read_class (t+h+j)
  rw [empty,sum_empty,zero_add,if_pos (show t≤t+h+j by omega),
    show t+h+j-t=j+h by omega] at row
  have cap:=mul_le_mul_of_nonneg_left (S.toNormalized.ub (j+h)) S.positive.le
  rw [mul_one] at cap
  have zero:=(S.bits _).resolve_right (fun eq=>by rw [eq] at row;linarith only [row,cap,S.below])
  rw [zero] at row
  exact ⟨(mul_eq_zero.mp row.symm).resolve_left S.fraction.1,zero⟩

theorem forbidden_gap {A B : Poly} {t a h p : ℕ} (S : Single A B t)
    (dim : t+(t+h)=A.natDegree) (pal : unitMask A=(unitMask A).reverse)
    (au : a∈units A) (ap : a≠0) (least : ∀i∈units A,i≠0 → a≤i) (un : p∈units A) :
    h≠p ∧ h≠a+p := by
  constructor
  · intro eq
    have z:=unit_slot_hole (i:=t) S dim pal S.b0 un (by omega)
    exact (mem_fracs.mp S.first_weight.1).1 z
  · intro eq
    have z:=unit_slot_hole (i:=a+t) S dim pal S.b0 un (by omega)
    have copy:=(S.least_unit_contact au ap least).2
    rw [copy] at z
    exact S.fraction.1 z

end Green28R23
