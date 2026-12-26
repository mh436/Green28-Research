import Assembly103
noncomputable section
open Polynomial Finset G103.Algebra
namespace G103.Poly
variable {a : ℝ} {U V : ZP} {B : RP}

def mask (S : Finset ℕ) : ZP := ∑ i ∈ S, X^i
theorem mask_at (S : Finset ℕ) (i : ℕ) :
    (mask S).coeff i = if i ∈ S then 1 else 0 := by
  simp only [mask,finset_sum_coeff,coeff_X_pow]
  rw [Finset.sum_ite_eq]
theorem mask_bits (S : Finset ℕ) : Bits (mask S) := by
  intro i;rw [mask_at];split <;> simp
theorem mask_support (S : Finset ℕ) : (mask S).support=S := by
  ext i;rw [mem_support_iff,mask_at];split <;> simp_all

def Binary (P : RP) : Prop := ∀ i : ℕ, P.coeff i = 0 ∨ P.coeff i = 1

theorem as_int {P : RP} (hp : Binary P) : P=liftR (mask P.support) := by
  ext i
  rw [lift_coeff,mask_at]
  rcases hp i with e|e <;> simp [mem_support_iff,e]

theorem from_actual (ha : Root a) (hu : Bits U) (hv : Bits V) (u0 : U.coeff 0=1)
    (pal : reflect U.natDegree U=U) (dv : V.natDegree < U.natDegree)
    (nb : B ≠ 0) (bb : ∀ i, 0 ≤ B.coeff i) (bin : Binary ((liftR U+C a*liftR V)*B)) :
    Nonempty (ArrayProof a U.support.card V.support.card ℕ) := by
  have first : liftR U+C a*liftR V ≠ 0 := by
    intro e
    have p := congrArg (fun P : RP => P.coeff 0) e
    simp only [coeff_add,coeff_C_mul,lift_coeff,u0,Int.cast_one,coeff_zero] at p
    rcases hv 0 with z|z
    · simp [z] at p
    · rw [z,Int.cast_one] at p;linarith only [p,ha.pos]
  have nz := mul_ne_zero first nb
  have eq := as_int bin
  refine array ha hu hv u0 pal dv (mask_bits _) ?_ bb eq
  intro e
  rw [e] at eq
  apply nz
  exact eq.trans (Polynomial.map_zero _)

end G103.Poly

namespace G103
open Poly

/-- No product with a nonzero nonnegative real factor can be binary in this range.
    Indices of V are arbitrary below the high endpoint. -/
theorem no_binary_product {a : ℝ} (ha : 0 < a) (cubic : a^3+a=1) (U V : ℤ[X])
    (hu : Bits U) (hv : Bits V) (u0 : U.coeff 0=1)
    (pal : reflect U.natDegree U=U) (dv : V.natDegree < U.natDegree)
    (nv : V ≠ 0) (bound : V.support.card ≤ 3 ∨ 4*V.support.card ≤ 3*U.support.card)
    (B : ℝ[X]) (nb : B ≠ 0) (bb : ∀ i, 0 ≤ B.coeff i) :
    ¬ Binary ((liftR U+C a*liftR V)*B) := by
  intro bin
  have h : Root a := ⟨ha,cubic⟩
  obtain ⟨u⟩ := from_actual h hu hv u0 pal dv nb bb bin
  exact ruled_out h u (size_u u0 dv) (positive_card nv) bound

/-- Independent shorter-parameter route with five bounded scores. -/
theorem three_light {a : ℝ} (ha : 0 < a) (cubic : a^3+a=1) (U V : ℤ[X])
    (hu : Bits U) (hv : Bits V) (u0 : U.coeff 0=1)
    (pal : reflect U.natDegree U=U) (dv : V.natDegree < U.natDegree)
    (three : V.support.card = 3)
    (B : ℝ[X]) (nb : B ≠ 0) (bb : ∀ i, 0 ≤ B.coeff i) :
    ¬ Binary ((liftR U+C a*liftR V)*B) := by
  intro bin
  have h : Root a := ⟨ha,cubic⟩
  obtain ⟨u⟩ := from_actual h hu hv u0 pal dv nb bb bin
  rw [three] at u
  exact three_only h u (size_u u0 dv)
end G103
#print axioms G103.no_binary_product
#print axioms G103.three_light
