import NarrowLayout
import ShortRecovery

noncomputable section
open Polynomial Green28 Green28R03 Green28R04
namespace Green28R14

theorem separated_bits (P Q : Poly) (s : Nat) (gap : P.natDegree<s) :
    Binary (P+X^s*Q) ↔ Binary P ∧ Binary Q := by
  constructor
  · intro bits
    constructor
    · intro i
      by_cases low : i<s
      · simpa only [coeff_add,coeff_X_pow_mul',if_neg (Nat.not_le_of_lt low),add_zero] using bits i
      · exact Or.inl (coeff_eq_zero_of_natDegree_lt (by omega))
    · intro j
      have z : P.coeff (j+s)=0 := coeff_eq_zero_of_natDegree_lt (by omega)
      simpa only [coeff_add,z,zero_add,coeff_X_pow_mul',if_pos (by omega : s≤j+s),
        Nat.add_sub_cancel] using bits (j+s)
  · rintro ⟨bp,bq⟩ i
    rw [coeff_add,coeff_X_pow_mul']
    split_ifs with hi
    · rw [coeff_eq_zero_of_natDegree_lt (p:=P) (by omega),zero_add]
      exact bq _
    · simpa only [add_zero] using bp i

theorem shift_bound (P : Poly) (s : Nat) : (X^s*P).natDegree≤s+P.natDegree := by
  simpa only [natDegree_X_pow] using natDegree_mul_le (p:=((X:Poly)^s)) (q:=P)

theorem upper_shift_sum (P Q : Poly) (s n : Nat) (small : P.natDegree<n) (tail : s+Q.natDegree<n) :
    (P+X^s*Q).natDegree<n :=
  lt_of_le_of_lt (natDegree_add_le _ _) (max_lt small (lt_of_le_of_lt (shift_bound Q s) tail))

/-- Four complete coefficient intervals. The first three have strict upper
degree bounds; zero coefficients, including constant terms, are allowed. -/
theorem four_sections (F I J K T : Poly) (s L v : Nat)
    (eq : F=I+X^s*J+X^L*K+X^(L+v)*T) (bits : Binary F)
    (ib : I.natDegree<s) (jb : s+J.natDegree<L) (kb : K.natDegree<v) :
    Binary I ∧ Binary J ∧ Binary K ∧ Binary T := by
  have ij := upper_shift_sum I J s L (by omega) jb
  have ijk := upper_shift_sum (I+X^s*J) K L (L+v) (by omega) (by omega)
  have bkbt := (separated_bits _ _ _ ijk).1 (eq ▸ bits)
  have bijk := (separated_bits _ _ _ ij).1 bkbt.1
  have bij := (separated_bits _ _ _ ib).1 bijk.1
  exact ⟨bij.1,bij.2,bijk.2,bkbt.2⟩

theorem zero_degree_constant (P : Poly) (deg : P.natDegree=0) : P=C (P.coeff 0) := by
  ext i
  by_cases zero : i=0
  · simp [zero]
  · rw [coeff_C,if_neg zero,coeff_eq_zero_of_natDegree_lt (by omega)]

theorem expand_long (P U D E : Poly) (t v L h : Nat) (tv : v=t+h) (ll : L=t+v) :
    (P+X^t*U+X^L*D)*(E+X^v) =
    P*E + X^t*(U*E+X^h*P) + X^L*(D*E+U) + X^(L+v)*D := by
  simp only [ll,tv,pow_add]
  ring

theorem expand_short (P D E H : Poly) (α : ℝ) (s v L h : Nat) (sv : s=v+h) (ll : L=s+v) :
    (P+X^s*C α+X^L*D)*(E+X^v*H) =
    P*E + X^v*(P*H+X^h*(C α*E)) + X^L*(D*E+C α*H) + X^(L+v)*(D*H) := by
  simp only [ll,sv,pow_add]
  ring

theorem coeff_down_nn (P : Poly) (t : Nat) (h : Nonneg P) : Nonneg (down P t) :=
  fun n => (coeff_down P t n).symm ▸ h _

theorem coeff_down_upper (P : Poly) (t : Nat) (h : ∀ n, P.coeff n≤1) (n : Nat) :
    (down P t).coeff n≤1 := (coeff_down P t n).symm ▸ h _

end Green28R14
