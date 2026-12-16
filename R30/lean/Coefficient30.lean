import Strict29
import TwoEnds27
import Mathlib.Algebra.Algebra.Operations
import Mathlib.FieldTheory.Adjoin
import Mathlib.LinearAlgebra.FiniteDimensional

noncomputable section
open Polynomial Finset Green28 Green28R06 Green28R17 Green28R21 Green28R27 Green28R29
namespace Green28R30

abbrev Space := Submodule ℚ ℝ

def coeffSpan (P : Poly) : Space := Submodule.span ℚ (Set.range P.coeff)

def coeffField (P : Poly) : IntermediateField ℚ ℝ :=
  IntermediateField.adjoin ℚ (Set.range P.coeff)

def asSpace (L : IntermediateField ℚ ℝ) : Space := Subalgebra.toSubmodule L.toSubalgebra

theorem inSpan (P : Poly) (i : ℕ) : P.coeff i∈coeffSpan P :=
  Submodule.subset_span ⟨i,rfl⟩

theorem span_one {P : Poly} (mon : P.Monic) : (1:ℝ)∈coeffSpan P :=
  mon.coeff_natDegree ▸ inSpan P P.natDegree

theorem coeff_in_field (P : Poly) (i : ℕ) : P.coeff i ∈ coeffField P :=
  IntermediateField.subset_adjoin ℚ (Set.range P.coeff) ⟨i,rfl⟩

theorem span_le_field (P : Poly) : coeffSpan P ≤ asSpace (coeffField P) := by
  apply Submodule.span_le.mpr
  rintro _ ⟨i,rfl⟩
  exact coeff_in_field P i

/-- Isolate one convolution term in a rational subspace after multiplication by a scalar. -/
theorem isolate {A B : Poly} {i j : ℕ} {M : Space} (w : ℝ)
    (total : (A*B).coeff (i+j)*w ∈ M)
    (rest : ∀ a b : ℕ, a+b=i+j → a≠i → A.coeff a*B.coeff b*w ∈ M) :
    A.coeff i*B.coeff j*w ∈ M := by
  let t:=Finset.antidiagonal (i+j)
  let f:=fun z : ℕ×ℕ => A.coeff z.1 * B.coeff z.2 * w
  have mem : (i,j)∈t:=Finset.mem_antidiagonal.mpr rfl
  have part : ∑ z∈t.erase (i,j), f z ∈ M:=by
    apply M.sum_mem
    rintro ⟨a,b⟩ h
    obtain ⟨ne,yes⟩:=mem_erase.mp h
    have eq : a+b=i+j:=Finset.mem_antidiagonal.mp yes
    exact rest a b eq (by intro e;apply ne;exact Prod.ext e (by change b=j;omega))
  rw [coeff_mul,Finset.sum_mul] at total
  change ∑ z∈t, f z ∈ M at total
  rw [←sum_erase_add t f mem] at total
  exact (M.add_mem_iff_right part).mp total

theorem field_le {A B : Poly} (mb : B.Monic) (bits : Binary (A*B)) :
    coeffField A ≤ coeffField B := by
  let L:=coeffField B
  apply IntermediateField.adjoin_le_iff.mpr
  rintro _ ⟨i,rfl⟩
  change A.coeff i∈L
  generalize en : A.natDegree-i=n
  induction n using Nat.strong_induction_on generalizing i with
  | h n ih =>
    have tot : (A*B).coeff (i+B.natDegree)*1∈asSpace L:=by
      rw [mul_one]
      rcases bits (i+B.natDegree) with h|h
      · rw [h];exact L.zero_mem
      rw [h];exact L.one_mem
    have e:=isolate (A:=A) (B:=B) (i:=i) (j:=B.natDegree) 1 tot (by
      intro a b eq ne
      rw [mul_one]
      by_cases out : B.natDegree<b
      · rw [coeff_eq_zero_of_natDegree_lt out,mul_zero];exact L.zero_mem
      by_cases over : A.natDegree<a
      · rw [coeff_eq_zero_of_natDegree_lt over,zero_mul];exact L.zero_mem
      exact L.mul_mem (ih (A.natDegree-a) (by omega) a rfl) (coeff_in_field B b))
    rw [mb.coeff_natDegree,mul_one,mul_one] at e
    exact e

theorem common_field {A B : Poly} (ma : A.Monic) (mb : B.Monic) (bits : Binary (A*B)) :
    coeffField A=coeffField B :=
  le_antisymm (field_le mb bits) (field_le ma (by rwa [mul_comm]))

end Green28R30
