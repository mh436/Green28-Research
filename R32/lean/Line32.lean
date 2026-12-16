import Rows32
import Power30

noncomputable section
open Polynomial Finset Green28 Green28R06 Green28R17 Green28R21 Green28R27 Green28R29 Green28R30
open FiniteDimensional
namespace Green28R32

def remap (P : Poly) (f : ℝ → ℝ) (z : f 0=0) : Poly :=
  ⟨P.toFinsupp.mapRange f z⟩

theorem read_remap (P : Poly) (f : ℝ → ℝ) (z : f 0=0) (i : ℕ) :
    (remap P f z).coeff i=f (P.coeff i) := rfl

/-- Assign the separating linear form on a direct extension, then extend to all reals. -/
theorem coordinate {W : Space} {x : ℝ} (out : x∉W) :
    ∃ φ : ℝ →ₗ[ℚ] ℚ, φ x=1 ∧ ∀ y∈W, φ y=0 := by
  obtain ⟨f,hf⟩:=(LinearPMap.supSpanSingleton ⟨W,0⟩ x (1:ℚ) out).toFun.exists_extend
  refine ⟨f,?_,?_⟩
  · have h:=LinearPMap.supSpanSingleton_apply_mk ⟨W,0⟩ x (1:ℚ) out 0 W.zero_mem 1
    simpa using (LinearMap.congr_fun hf _).trans h
  intro y hy
  have h:=LinearPMap.supSpanSingleton_apply_mk ⟨W,0⟩ x (1:ℚ) out y hy 0
  simpa using (LinearMap.congr_fun hf _).trans h

abbrev RatLine := Submodule.span ℚ ({(1:ℝ)} : Set ℝ)

theorem one_line : (1:ℝ)∈RatLine:=Submodule.subset_span (Set.mem_singleton _)

theorem binary_dim {P : Poly} (bits : Binary P) : finrank ℚ (coeffSpan P) ≤ 1 := by
  have le : coeffSpan P≤RatLine:=by
    apply Submodule.span_le.mpr
    rintro _ ⟨i,rfl⟩
    rcases bits i with z|o
    · rw [z];exact RatLine.zero_mem
    rw [o];exact one_line
  exact (Submodule.finrank_le_finrank_of_le le).trans (finrank_span_singleton (one_ne_zero : (1:ℝ)≠0)).le

structure Line (A U V : Poly) (p : ℕ) : Prop where
  pos : 0<p
  u0 : U.coeff 0=1
  early : Below V p
  vp : V.coeff p=1
  unit : ∀ i, A.coeff i=0 ∨ A.coeff i=1 → V.coeff i=0 ∧ U.coeff i=A.coeff i
  split : ∀ i, ∃ x y : ℚ, U.coeff i=(x:ℝ) ∧ V.coeff i=(y:ℝ) ∧
    A.coeff i=x • (1:ℝ) + y • A.coeff p

theorem first_outside {A : Poly} (dim : finrank ℚ (coeffSpan A)=2) :
    ∃ p : ℕ, A.coeff p∉RatLine := by
  by_contra! all
  have le : coeffSpan A≤RatLine:=Submodule.span_le.mpr (by rintro _ ⟨i,rfl⟩;exact all i)
  have h:=Submodule.finrank_le_finrank_of_le le
  have e : finrank ℚ RatLine=1:=finrank_span_singleton (one_ne_zero : (1:ℝ)≠0)
  omega

theorem affine_line {A : Poly} (ma : A.Monic) (a0 : A.coeff 0=1)
    (dim : finrank ℚ (coeffSpan A)=2) : ∃ U V p, Line A U V p := by
  classical
  let p:=Nat.find (first_outside dim)
  have bad : A.coeff p∉RatLine:=Nat.find_spec (first_outside dim)
  have pos : 0<p:=by
    by_contra! h
    apply bad
    rw [show p=0 by omega,a0];exact one_line
  let W:=Submodule.span ℚ ({(1:ℝ),A.coeff p} : Set ℝ)
  have sub : W≤coeffSpan A:=by
    apply Submodule.span_le.mpr
    rintro x (rfl|h)
    · exact span_one ma
    rw [Set.mem_singleton_iff] at h
    rw [h];exact inSpan _ _
  letI:=span_finite A
  letI:=Submodule.finiteDimensional_of_le sub
  have full : W=coeffSpan A:=by
    have lt : RatLine<W:=by
      refine lt_of_le_of_ne (Submodule.span_mono (by simp)) ?_
      intro eq
      exact bad (eq.symm ▸ (show A.coeff p∈W from Submodule.subset_span (by simp)))
    have e : finrank ℚ RatLine=1:=finrank_span_singleton (one_ne_zero : (1:ℝ)≠0)
    have :=Submodule.finrank_lt_finrank_of_lt lt
    exact eq_of_le_of_finrank_le sub (by omega)
  obtain ⟨φ,top,off⟩:=coordinate bad
  let V:=remap A (fun t=>(φ t:ℝ)) (by simp)
  let U:=A-C (A.coeff p)*V
  have vr (i) : V.coeff i=(φ (A.coeff i):ℝ):=rfl
  have fixed (i) (hi : A.coeff i∈RatLine) : V.coeff i=0 ∧ U.coeff i=A.coeff i:=by
    have z : V.coeff i=0:=by rw [vr,off _ hi];norm_num
    refine ⟨z,?_⟩
    simp only [U,coeff_sub,coeff_C_mul,z,mul_zero,sub_zero]
  refine ⟨U,V,p,pos,(fixed 0 (a0.symm ▸ one_line)).2.trans a0,?_,?_,?_,?_⟩
  · intro i lt
    exact (fixed i (by by_contra h;exact Nat.find_min (first_outside dim) lt h)).1
  · rw [vr,top];norm_num
  · intro i h
    apply fixed
    rcases h with z|o
    · rw [z];exact RatLine.zero_mem
    rw [o];exact one_line
  intro i
  have mem : A.coeff i∈W:=by rw [full];exact inSpan _ _
  obtain ⟨x,y,e⟩:=Submodule.mem_span_pair.mp mem
  have v : V.coeff i=(y:ℝ):=by rw [vr,←e,map_add,map_smul,map_smul,off _ one_line,top];simp
  refine ⟨x,y,?_,v,e.symm⟩
  dsimp only [U]
  rw [coeff_sub,coeff_C_mul,v,←e,Rat.smul_def,Rat.smul_def]
  ring

end Green28R32
