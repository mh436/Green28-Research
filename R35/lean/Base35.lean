import Separation35

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R04 Green28R06 Green28R16 Green28R17
open Green28R21 Green28R27 Green28R29 Green28R30 Green28R32 FiniteDimensional
namespace Green28R35

variable {A B F G U V : Poly} {p t h i j : ℕ} {φ : Form}

theorem slopeUnique (H : Normalized A B) (L : Ends A U V p t)
    {c v : ℚ} (e : A.coeff (A.natDegree-t)=(c:ℝ)+v*A.coeff p) :
    V.leadingCoeff=(v:ℝ) := by
  obtain ⟨b,w,lead,_,orig⟩ := L.slope
  rw [lead]
  by_contra ne
  have nz : (w:ℝ)-v ≠ 0 := sub_ne_zero.mpr ne
  have rat : ∃ r : ℚ, A.coeff p=(r:ℝ) := by
    refine ⟨(c-b)/(w-v),?_⟩
    push_cast
    apply (eq_div_iff nz).mpr
    linarith only [orig,e]
  have bit := integerBit (factor_integral H.ma H.mb H.bits p) rat (H.ha _) (H.ua _)
  exact one_ne_zero (L.vp.symm.trans ((L.flag p).mpr bit))

theorem signs (H : Normalized A B) (L : Ends A U V p t) :
    (V.leadingCoeff=1 ↔ A.coeff p=A.coeff (A.natDegree-t)) ∧
    (V.leadingCoeff= -1 ↔ A.coeff p + A.coeff (A.natDegree-t)=1) := by
  refine ⟨⟨(slopeTests H L).1,fun e => ?_⟩,⟨(slopeTests H L).2,fun e => ?_⟩⟩
  · simpa only [Rat.cast_one] using slopeUnique H L (c:=0) (v:=1) (by simp [e])
  simpa only [Rat.cast_one,Rat.cast_neg] using slopeUnique H L (c:=1) (v:=-1)
    (by push_cast; linarith only [e])

theorem shiftedStrict (ma : A.Monic) (ha : Nonneg A) (hb : Nonneg B)
    (bits : Binary (A*B)) (H : Normalized F G) (right : X^j*G=B) :
    strictPositions B = (strictPositions G).image (j+·) ∧ strictValues B = strictValues G := by
  rw [strictValues,strictValues,strict_eq ma hb ha (by rwa [mul_comm]),
    strict_eq H.ma H.hb H.ha (by rw [mul_comm]; exact H.bits),←right]
  exact ⟨fracs_shift G j,weightValues_shift G j⟩

theorem shiftedBoundary (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B)
    (bits : Binary (A*B)) (H : Normalized F G) (left : X^i*F=A) (b : Boundary F p t) :
    Boundary A (i+p) t ∧ A.coeff (i+p)=F.coeff p ∧
    A.coeff (A.natDegree-t)=F.coeff (F.natDegree-t) := by
  have shift : strictPositions A=(strictPositions F).image (i+·) := by
    rw [strict_eq mb ha hb bits,strict_eq H.mb H.ha H.hb H.bits,←left,fracs_shift]
  obtain ⟨l,r,td,x,y,m⟩ := b
  have d : A.natDegree=i+F.natDegree := by
    rw [←left,natDegree_mul (pow_ne_zero _ X_ne_zero) H.ma.ne_zero,natDegree_X_pow]
  have de : A.natDegree-t=i+(F.natDegree-t) := by omega
  refine ⟨?_,by rw [←left,shift_read],by rw [de,←left,shift_read]⟩
  rw [Boundary,de,shift]
  refine ⟨by omega,r,by omega,mem_image.mpr ⟨p,x,rfl⟩,mem_image.mpr ⟨_,y,rfl⟩,?_⟩
  intro y hy
  obtain ⟨u,hu,rfl⟩ := mem_image.mp hy
  have := m _ hu
  omega

theorem shiftedRank (ma : A.Monic) (mb : B.Monic) (bits : Binary (A*B))
    (H : Normalized F G) (left : X^i*F=A) (right : X^j*G=B)
    (dim : finrank ℚ (coeffSpan A)=2) :
    finrank ℚ (coeffSpan F)=2 ∧ finrank ℚ (coeffField F)=finrank ℚ (coeffField A) := by
  have df := dim
  rw [←left,span_shift] at df
  refine ⟨df,?_⟩
  rw [right_rank H.ma H.mb H.bits df,right_rank ma mb bits dim,←right,span_shift]

end Green28R35
