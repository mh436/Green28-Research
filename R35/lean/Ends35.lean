import Affine32

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R04 Green28R06 Green28R16 Green28R17
open Green28R21 Green28R27 Green28R29 Green28R30 Green28R32 FiniteDimensional
namespace Green28R35

theorem rationalIntegral {x : ℝ} (hi : IsIntegral ℤ x) (rat : ∃ q : ℚ, x=(q:ℝ)) :
    ∃ z : ℤ, x=(z:ℝ) := by
  obtain ⟨q,rfl⟩ := rat
  have h : IsIntegral ℤ q := (isIntegral_algHom_iff (algebraMap ℚ ℝ).toIntAlgHom
    (algebraMap ℚ ℝ).injective).mp hi
  obtain ⟨z,hz⟩ := UniqueFactorizationMonoid.integer_of_integral h
  change (z:ℚ)=q at hz
  exact ⟨z,by rw [←hz]; simp⟩

theorem integerBit {x : ℝ} (hi : IsIntegral ℤ x) (rat : ∃ q : ℚ, x=(q:ℝ))
    (lo : 0≤x) (up : x≤1) : x=0 ∨ x=1 := by
  obtain ⟨z,rfl⟩ := rationalIntegral hi rat
  norm_cast at lo up ⊢
  omega

variable {A B U V : Poly} {p t : ℕ}

theorem lineRead (L : Line A U V p) (i : ℕ) :
    A.coeff i=U.coeff i + V.coeff i * A.coeff p := by
  obtain ⟨x,y,u,v,e⟩ := L.split i
  rw [u,v,e,Rat.smul_def,Rat.smul_def,mul_one]

theorem unitIff (H : Normalized A B) (L : Line A U V p) (i : ℕ) :
    V.coeff i=0 ↔ A.coeff i=0 ∨ A.coeff i=1 := by
  refine ⟨fun z => ?_,fun h => (L.unit i h).1⟩
  obtain ⟨x,_,u,_,_⟩ := L.split i
  exact integerBit (factor_integral H.ma H.mb H.bits i)
    ⟨x,by rw [lineRead L i,z,zero_mul,add_zero,u]⟩ (H.ha i) (H.ua i)

structure Ends (A U V : Poly) (p t : ℕ) extends Line A U V p : Prop where
  mon : U.Monic
  deg : U.natDegree = A.natDegree
  tail : V.natDegree + t = A.natDegree
  later : 0 < t
  nz : V ≠ 0
  flag : ∀ i, V.coeff i=0 ↔ A.coeff i=0 ∨ A.coeff i=1

theorem getEnds (H : Normalized A B) (L : Line A U V p) :
    Ends A U V p (A.natDegree - V.natDegree) := by
  have vn : V ≠ 0 := by
    intro bad
    have e := L.vp
    rw [bad,coeff_zero] at e
    exact zero_ne_one e
  have uD := L.unit A.natDegree (Or.inr H.ma.coeff_natDegree)
  have above (i : ℕ) (h : A.natDegree < i) : V.coeff i = 0 ∧ U.coeff i = 0 := by
    have z := coeff_eq_zero_of_natDegree_lt h
    have e := L.unit i (Or.inl z)
    exact ⟨e.1,e.2.trans z⟩
  have vD : V.natDegree < A.natDegree := by
    by_contra! b
    apply leadingCoeff_ne_zero.mpr vn
    change V.coeff V.natDegree = 0
    rcases b.eq_or_lt with eq|lt
    · rw [←eq]; exact uD.1
    exact (above _ lt).1
  have u : U.coeff A.natDegree = 1 := uD.2.trans H.ma.coeff_natDegree
  have eq : U.natDegree = A.natDegree := le_antisymm
    (natDegree_le_iff_coeff_eq_zero.mpr (fun i hi => (above i hi).2))
    (le_natDegree_of_ne_zero (show U.coeff A.natDegree ≠ 0 by rw [u]; exact one_ne_zero))
  have m : U.Monic := by
    change U.coeff U.natDegree=1
    rwa [eq]
  exact ⟨L,m,eq,by omega,by omega,vn,unitIff H L⟩

def Boundary (P : Poly) (p t : ℕ) : Prop :=
  0 < p ∧ 0 < t ∧ t ≤ P.natDegree ∧ p ∈ strictPositions P ∧
  P.natDegree-t ∈ strictPositions P ∧
  ∀ i ∈ strictPositions P, p ≤ i ∧ i ≤ P.natDegree-t

theorem Ends.boundary (L : Ends A U V p t) (H : Normalized A B) : Boundary A p t := by
  have d : A.natDegree-t = V.natDegree := by have := L.tail; omega
  have mem (i : ℕ) : i∈strictPositions A ↔ V.coeff i ≠ 0 := by
    rw [strict_eq H.mb H.ha H.hb H.bits,mem_fracs]
    simp only [ne_eq,L.flag,not_or]
  have tail := L.tail
  refine ⟨L.pos,L.later,by omega,(mem _).mpr (by rw [L.vp]; exact one_ne_zero),
    (mem _).mpr ?_,fun i hi => ?_⟩
  · rw [d]; exact leadingCoeff_ne_zero.mpr L.nz
  · have nz := (mem i).mp hi
    rw [d]
    exact ⟨le_of_not_gt (fun h => nz (L.early i h)),le_natDegree_of_ne_zero nz⟩

theorem Ends.slope (L : Ends A U V p t) :
    ∃ c v : ℚ, V.leadingCoeff=(v:ℝ) ∧ v≠0 ∧
      A.coeff (A.natDegree-t)=(c:ℝ)+v*A.coeff p := by
  have d : A.natDegree-t = V.natDegree := by have := L.tail; omega
  obtain ⟨x,y,hx,hy,_⟩ := L.split V.natDegree
  refine ⟨x,y,hy,?_,?_⟩
  · intro h
    apply leadingCoeff_ne_zero.mpr L.nz
    change V.coeff V.natDegree=0
    rw [hy,h,Rat.cast_zero]
  · rw [d,lineRead L.toLine V.natDegree,hx,hy]

end Green28R35
