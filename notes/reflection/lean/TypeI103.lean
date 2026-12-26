import Final103
noncomputable section
open Polynomial Finset G103.Poly
namespace G103
theorem mask_le (S : Finset ℕ) (D : ℕ) (h : ∀ i ∈ S, i ≤ D) : (mask S).natDegree ≤ D := by
  apply natDegree_le_iff_coeff_eq_zero.mpr
  intro i hi
  rw [mask_at,if_neg (fun e => (not_le.mpr hi) (h i e))]

/-- Historical type I. The step inequalities alone suffice; the three labelled
    positions need no geometric relations beyond strict internal ordering. -/
theorem type_I {a : ℝ} (ha : 0 < a) (cubic : a^3+a=1)
    (U : ℤ[X]) (hu : Bits U) (u0 : U.coeff 0=1) (pal : reflect U.natDegree U=U)
    (p e S : ℕ) (he : 0 < e) (hes : e < S) (hd : p+S < U.natDegree)
    (B : ℝ[X]) (nb : B ≠ 0) (bb : ∀ i, 0 ≤ B.coeff i) :
    ¬ Binary ((liftR U+C a*X^p*(1+X^e+X^S))*B) := by
  let T : Finset ℕ := {p,p+e,p+S}
  have card : (mask T).support.card=3 := by
    rw [mask_support]
    exact card_eq_three.mpr ⟨p,p+e,p+S,by omega,by omega,by omega,rfl⟩
  have deg : (mask T).natDegree < U.natDegree := by
    apply lt_of_le_of_lt (mask_le T (p+S) _) hd
    intro i hi
    simp only [T,mem_insert,mem_singleton] at hi
    omega
  have h : liftR (mask T)=X^p*(1+X^e+X^S) := by
    have ne : p ∉ ({p+e,p+S} : Finset ℕ) := by simp;omega
    have ns : p+e ∉ ({p+S} : Finset ℕ) := by simp;omega
    dsimp only [T] at *
    rw [mask,sum_insert ne,sum_insert ns,sum_singleton]
    simp only [liftR,Polynomial.map_add,Polynomial.map_pow,Polynomial.map_X,Polynomial.map_mul,pow_add]
    ring
  rw [mul_assoc (C a),← h]
  exact three_light ha cubic U (mask T) hu (mask_bits _) u0 pal deg card B nb bb
end G103
