import ExtremePartners

noncomputable section
open Finset Polynomial Green28 Green28R17
namespace Green28R18

theorem original_values_repeat {A B : Poly} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (binary : Binary (A*B))
    (single : (fracs A).card=1) (three : (weightValues B).card=3)
    {w : ℝ} (wt : w∈weightValues B) : ∃ n m : ℕ,n<m ∧ B.coeff n=w ∧ B.coeff m=w := by
  obtain ⟨a,b,U,V,sa,sb,N⟩:=split_lowest ma mb ha hb binary
  have inj : Function.Injective (a+·) := fun _ _ eq=>Nat.add_left_cancel eq
  rw [←sa,fracs_shift,card_image_of_injective _ inj] at single
  obtain ⟨t,sole⟩:=card_eq_one.mp single
  let _P : Single U V t:=⟨N,sole⟩
  rw [←sb,weightValues_shift] at three wt
  obtain ⟨i,j,lt,ei,ej⟩:=three_values_repeat _P three wt
  have v (z) : B.coeff (b+z)=V.coeff z := by
    rw [←sb,coeff_X_pow_mul',if_pos (by omega),show b+z-b=z by omega]
  exact ⟨b+i,b+j,by omega,(v i).trans ei,(v j).trans ej⟩

/-- With two occurrences the two partner rows are equidistant from the fractional row. -/
theorem two_sites_force_midpoint {A B : Poly} {t} (P : Single A B t) (three : (weightValues B).card=3)
    {l h : ℕ} (order : l<h) (frac : l∈fracs B) (nu : B.coeff l≠A.coeff t)
    (nv : B.coeff l≠1-A.coeff t) (same : B.coeff h=B.coeff l)
    (only : ∀ z,B.coeff z=B.coeff l → z=l ∨ z=h) :
    ∃ i∈units A, ∃ j∈units A, i<t ∧ t<j ∧ t-i=h-l ∧ j-t=h-l := by
  have fh : h∈fracs B := by rw [mem_fracs,same];exact mem_fracs.mp frac
  obtain ⟨m,fm,ml,em⟩:=third_weight_partner P three frac nu nv
  obtain ⟨n,fn,nh,en⟩:=third_weight_partner P three fh (same ▸ nu) (same ▸ nv)
  have mh:=(only m em).resolve_left ml
  have nl:=(only n (en.trans same)).resolve_right nh
  obtain ⟨_,i,ui,eqi⟩:=mem_fiber.mp fm
  obtain ⟨_,j,uj,eqj⟩:=mem_fiber.mp fn
  exact ⟨i,ui,j,uj,by omega,by omega,by omega,by omega⟩
end Green28R18
