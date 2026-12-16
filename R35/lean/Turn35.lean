import Tags35

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R04 Green28R06 Green28R16 Green28R17
open Green28R21 Green28R27 Green28R29 Green28R30 Green28R32 FiniteDimensional
namespace Green28R35

variable {A B U V : Poly} {p t h : ℕ} {φ : Form}

theorem reverseNorm (H : Normalized A B) : Normalized A.reverse B.reverse :=
  ⟨monic_reflect_unit A _ le_rfl H.a0,monic_reflect_unit B _ le_rfl H.b0,
   (fun n=>(coeff_reverse A n).symm ▸ H.ha _),(fun n=>(coeff_reverse B n).symm ▸ H.hb _),
   by rw [←reverse_mul_of_domain];exact (bit_reflect _ _).2 H.bits,
   by simpa only [coeff_zero_reverse] using H.ma,by simpa only [coeff_zero_reverse] using H.mb⟩

theorem revDegree (P : Poly) (p0 : P.coeff 0=1) : P.reverse.natDegree=P.natDegree := by
  apply le_antisymm (reverse_natDegree_le P)
  apply le_natDegree_of_ne_zero
  rw [coeff_reverse,revAt_le le_rfl,Nat.sub_self,p0];exact one_ne_zero

theorem revSpan (P : Poly) : coeffSpan P.reverse = coeffSpan P := by
  apply le_antisymm <;> apply Submodule.span_le.mpr <;> rintro _ ⟨i,rfl⟩
  · rw [coeff_reverse];exact inSpan _ _
  have h := inSpan P.reverse (revAt P.natDegree i)
  rwa [coeff_reverse,revAt_invol] at h

theorem Boundary.unique {p' t' : ℕ} (e : Boundary A p t) (g : Boundary A p' t') :
    p=p' ∧ t=t' := by
  obtain ⟨_,_,l,x,y,a⟩ := e
  obtain ⟨_,_,l',x',y',b⟩ := g
  have i := a _ x'
  have j := a _ y'
  have k := b _ x
  have m := b _ y
  omega

theorem revBoundary (H : Normalized A B) (e : Boundary A p t) :
    Boundary A.reverse t p := by
  have hr := reverseNorm H
  obtain ⟨pp,tp,td,x,y,m⟩ := e
  have bound (j) (hj : j∈strictPositions A) : j≤A.natDegree :=
    le_natDegree_of_ne_zero (mem_support_iff.mp (mem_filter.mp hj).1)
  have pd := bound p x
  have rev (j) (hj : j≤A.natDegree) :
      j∈strictPositions A.reverse ↔ A.natDegree-j∈strictPositions A := by
    rw [strict_eq H.mb H.ha H.hb H.bits,strict_eq hr.mb hr.ha hr.hb hr.bits,
        mem_fracs,mem_fracs,coeff_reverse,revAt_le hj]
  unfold Boundary
  rw [revDegree _ H.a0]
  refine ⟨tp,pp,pd,(rev _ td).mpr y,?_,?_⟩
  · rw [rev _ (by omega),show A.natDegree-(A.natDegree-p)=p by omega]
    exact x
  intro i hi
  have lim := le_natDegree_of_ne_zero (mem_support_iff.mp (mem_filter.mp hi).1)
  rw [revDegree _ H.a0] at lim
  have f := m _ ((rev i lim).mp hi)
  omega

theorem differentEnds (H : Normalized A B) (L : Ends A U V p t)
    (top : Top (A.coeff p) h φ) (hh : 0<h) : p ≠ t := by
  intro eq
  have b := (leftTag H L top (k:=1) (by decide) hh).member H top
  rw [one_mul] at b
  have nz := mem_support_iff.mp (mem_filter.mp b).1
  obtain ⟨hp,_,td,_,l,_⟩ := L.boundary H
  have hit := unit_pair_unique A B H.ha H.hb H.bits A.natDegree 0 (A.natDegree-t) p
    H.ma.coeff_natDegree H.b0 (mem_support_iff.mp (mem_filter.mp l).1) nz (by omega)
  omega

end Green28R35
