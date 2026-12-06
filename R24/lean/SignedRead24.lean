import ColumnRead24

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22
namespace Green28R24

/-- A signed exponent reads zero strictly to the left of the constant term. -/
def atZ {R : Type*} [Semiring R] (P : R[X]) (i : ℤ) : R:=if 0≤i then P.coeff i.toNat else 0

@[simp] theorem atZ_nat {R : Type*} [Semiring R] (P : R[X]) (i : ℕ) : atZ P i=P.coeff i:=by simp [atZ]
theorem atZ_neg {R : Type*} [Semiring R] (P : R[X]) {i : ℤ} (neg : i<0) : atZ P i=0:=by simp [atZ,not_le_of_gt neg]
theorem atZ_add {R : Type*} [Semiring R] (P Q : R[X]) (i : ℤ) : atZ (P+Q) i=atZ P i+atZ Q i:=by
  by_cases h : 0≤i <;> simp [atZ,h,coeff_add]
theorem atZ_sub {R : Type*} [Ring R] (P Q : R[X]) (i : ℤ) : atZ (P-Q) i=atZ P i-atZ Q i:=by
  by_cases h : 0≤i <;> simp [atZ,h,coeff_sub]
theorem atZ_scalar {R : Type*} [Semiring R] (x : R) (P : R[X]) (i : ℤ) : atZ (C x*P) i=x*atZ P i:=by
  by_cases h : 0≤i <;> simp [atZ,h,coeff_C_mul]
theorem atZ_shift {R : Type*} [Semiring R] (P : R[X]) (n : ℕ) (i : ℤ) : atZ (X^n*P) i=atZ P (i-n) := by
  by_cases h : (n:ℤ)≤i
  · have ni:=Int.toNat_of_nonneg (show 0≤i by omega)
    have nj:=Int.toNat_of_nonneg (show 0≤i-(n:ℤ) by omega)
    simp only [atZ,if_pos (show (0:ℤ)≤i by omega),if_pos (show (0:ℤ)≤i-n by omega),
      coeff_X_pow_mul',if_pos (show n≤i.toNat by omega),show i.toNat-n=(i-n).toNat by omega]
  · rw [atZ_neg _ (by omega : i-(n:ℤ)<0)]
    by_cases pos : 0≤i
    · have ni:=Int.toNat_of_nonneg pos
      simp only [atZ,if_pos pos,coeff_X_pow_mul',if_neg (show ¬n≤i.toNat by omega)]
    · simp [atZ,pos]

theorem atZ_cast (P : ℤ[X]) (i : ℤ) : atZ (asReal P) i=(atZ (R:=ℤ) P i:ℝ):=by
  by_cases h : 0≤i <;> simp [atZ,h,as_real_coeff]

theorem zread_nonneg {B : Poly} (hb : Nonneg B) (i : ℤ) : 0≤atZ B i:=by
  by_cases h : 0≤i
  · simpa only [atZ,if_pos h] using hb i.toNat
  · simp [atZ,h]
theorem zread_cap {A B : Poly} {r} (S : Single A B r) (i : ℤ) : atZ B i≤1:=by
  by_cases h : 0≤i <;> simp [atZ,h,S.toNormalized.ub]
theorem zread_binary {F : Poly} (bits : Binary F) (i : ℤ) : atZ F i=0 ∨ atZ F i=1:=by
  by_cases h : 0≤i
  · simpa only [atZ,if_pos h] using bits i.toNat
  · simp [atZ,h]
theorem zread_low {A B : Poly} {r} (S : Single A B r) {i : ℤ} (low : i<r) :
    atZ B i=0 ∨ atZ B i=1 := by
  by_cases h : 0≤i
  · have ni:=Int.toNat_of_nonneg h
    simpa [atZ,h] using low_bit S (show i.toNat<r by omega)
  · simp [atZ,h]

theorem atZ_inv {P I : ℤ[X]} {N : ℕ} (v : InverseAt P I N) (R : Poly) {i : ℤ} (hi : i<N) :
    atZ (R*asReal (P*I)) i=atZ R i := by
  by_cases h : 0≤i
  · have ni:=Int.toNat_of_nonneg h
    simpa [atZ,h] using v.real_prefix R (show i.toNat<N by omega)
  · simp [atZ,h]

theorem real_quotient_row {A B : Poly} {r N} {I : ℤ[X]} (S : Single A B r) (v : InverseAt (unitMask A) I N)
    (R : ℤ[X]) {i : ℤ} (bound : i<N) :
    (atZ (R:=ℤ) (R*I*actualWord A B) i:ℝ)=atZ (asReal R*B) i + A.coeff r*atZ (asReal (R*I)*B) (i-r) := by
  by_cases h : 0≤i
  · have ni:=Int.toNat_of_nonneg h
    have eq:=actual_quotient_row S v R i.toNat (by omega)
    have eq' : slot (asReal (R*I)*B) r i.toNat=atZ (asReal (R*I)*B) (i-r):=by
      by_cases fit : (r:ℤ)≤i
      · have nj:=Int.toNat_of_nonneg (show 0≤i-(r:ℤ) by omega)
        simp only [slot,atZ,if_pos (show r≤i.toNat by omega),if_pos (show (0:ℤ)≤i-r by omega)]
        congr 1;omega
      · simp [slot,atZ,show ¬r≤i.toNat by omega,show ¬(0:ℤ)≤i-r by omega]
    rw [eq'] at eq
    simp only [atZ,if_pos h];change _=_+A.coeff r*atZ (asReal (R*I)*B) (i-r)
    linarith only [eq]
  · simp [atZ,h,show ¬(0:ℤ)≤i-r by omega]

end Green28R24
