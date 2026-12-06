import SpanCount

noncomputable section
open Finset Polynomial Green28 Green28R17 Green28R06
namespace Green28R18

/-- The named original exponent may be shifted by an arbitrary initial power of X. -/
theorem original_three_ends {A B : Poly} {t : ℕ} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (binary : Binary (A*B)) (single : fracs A={t})
    (three : (weightValues B).card=3) :
    (∃ i∈units A, ∃ j∈units A, ∃ k∈units A, ∃ l∈units A, i<j ∧ j<t ∧ t<k ∧ k<l) ∧
      ∃ x y : ℕ, x<y ∧ B.coeff x=A.coeff t ∧ B.coeff y=A.coeff t := by
  obtain ⟨a,b,U,V,sa,sb,N⟩:=split_lowest ma mb ha hb binary
  have orig : t∈fracs A:=by rw [single];simp
  rw [←sa,fracs_shift,mem_image] at orig
  obtain ⟨q,hq,et⟩:=orig
  have sole : fracs U={q} := by
    ext z;rw [mem_singleton];constructor
    · intro hz
      have here : a+z∈fracs A := by rw [←sa,fracs_shift];exact mem_image_of_mem _ hz
      rw [single,mem_singleton] at here
      omega
    · rintro rfl;exact hq
  let P : Single U V q:=⟨N,sole⟩
  have sz : (weightValues V).card=3 := by rwa [←sb,weightValues_shift] at three
  obtain ⟨j,hj,k,hk,jp,jq,qk,kd⟩:=inner_units P sz
  have unit (i) (hi : i∈units U) : a+i∈units A := by
    rw [←sa,units_shift];exact mem_image_of_mem _ hi
  have au : A.coeff t=U.coeff q := by rw [←sa,←et,coeff_X_pow_mul',if_pos (by omega),show a+q-a=q by omega]
  have bv (j) : B.coeff (b+j)=V.coeff j := by rw [←sb,coeff_X_pow_mul',if_pos (by omega),show b+j-b=j by omega]
  obtain ⟨g,_,_,_,_,y,order,e1,e2⟩:=three_value_span P sz
  constructor
  · exact ⟨a+0,unit 0 (mem_units.mpr N.a0),a+j,unit j hj,a+k,unit k hk,
      a+U.natDegree,unit _ (mem_units.mpr N.ma.coeff_natDegree),by omega,by omega,by omega,by omega⟩
  · exact ⟨b+(q+g),b+y,by omega,(bv _).trans (e1.trans au.symm),(bv _).trans (e2.trans au.symm)⟩
end Green28R18
