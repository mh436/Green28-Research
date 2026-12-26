import Dice109
import Mathlib.Algebra.Polynomial.Derivative
noncomputable section
open Polynomial Finset G103.Poly G103.Label G104 G105 G108
namespace G109
variable {U V G L T : ZP} {n : ℕ}
def moment (P : ZP) : ℤ := P.derivative.eval 1

theorem moment_prod (A B : ZP) :
    moment (A*B)=moment A * B.eval 1 + A.eval 1 * moment B := by
  simp only [moment,derivative_mul,eval_add,eval_mul]

theorem moment_range (bound : U.natDegree≤n) :
    moment U = ∑ i ∈ range (n+1), U.coeff i * (i:ℤ) := by
  rw [moment,derivative_eval,Polynomial.sum_def]
  simp only [one_pow,mul_one]
  refine sum_subset ?_ ?_
  · intro i hi; exact mem_range.mpr (Nat.lt_succ_of_le
      ((le_natDegree_of_ne_zero (mem_support_iff.mp hi)).trans bound))
  intro i _ h;rw [show U.coeff i=0 by by_contra n;exact h (mem_support_iff.mpr n),zero_mul]

theorem moment_reflect (bound : U.natDegree≤n) :
    moment (reflect n U) + moment U = U.eval 1*n := by
  rw [moment_range (reflected_le bound),moment_range bound,←sum_coeff bound,
    ← sum_range_reflect (fun i => (reflect n U).coeff i * (i:ℤ)) (n+1),
    sum_mul,←sum_add_distrib]
  apply Finset.sum_congr rfl
  intro i hi
  have h : i≤n := Nat.le_of_lt_succ (mem_range.mp hi)
  rw [show n+1-1=n by omega,coeff_reflect,revAt_le (Nat.sub_le _ _),Nat.sub_sub_self h, Nat.cast_sub h]
  ring

theorem centre (el : U=G*L) (et : V=G*T) (hu : Bits U) (hv : Bits V)
    (pal : reflect L.natDegree L = L) :
    (U.support.card:ℤ) ∣ 2 * V.support.card * moment U := by
  have h := moment_reflect (le_refl L.natDegree)
  rw [pal] at h
  refine ⟨2 * T.eval 1 * moment G + V.eval 1 * L.natDegree,?_⟩
  rw [←sum_bits hu,←sum_bits hv,el,et,moment_prod,eval_mul,eval_mul]
  have e := congrArg (fun x => (G.eval 1)^2 * T.eval 1 * x) h
  dsimp only at e
  linarith only [e]

def Centred (H L : Finset ℤ) := (H.card:ℤ) ∣ 2 * L.card * ∑ x ∈ H, x

theorem tags {H : Finset ℤ} {l : ℤ} (low : ∀ x∈H, l≤x) :
    moment (indic l H) = (∑ x ∈ H, x) - H.card*l := by
  rw [moment,derivative_eval,Polynomial.sum_def]
  simp only [one_pow,mul_one]
  have e : ∑ i ∈ (indic l H).support, (indic l H).coeff i * (i:ℤ) =
      ∑ i ∈ (indic l H).support, (i:ℤ) := by
    apply Finset.sum_congr rfl
    intro i hi
    rw [((show Bits (indic l H) from mask_bits _) i).resolve_left (mem_support_iff.mp hi),one_mul]
  rw [e,indic,mask_support,shifts,Finset.sum_image (off_inj low)]
  calc
    _ = ∑ x ∈ H, (x-l) := Finset.sum_congr rfl (fun x hx => off_cast (low x hx))
    _ = _ := by rw [sum_sub_distrib,sum_const,nsmul_eq_mul]

theorem centred {H K : Finset ℤ} {l : ℤ} (low : ∀ x∈H, l≤x) (low' : ∀ x∈K, l≤x)
    (h : ((indic l H).support.card:ℤ) ∣ 2*(indic l K).support.card * moment (indic l H)) :
    Centred H K := by
  rw [G103.Label.count low,G103.Label.count low',tags low] at h
  obtain ⟨z,hz⟩ := h
  refine ⟨z+2*K.card*l,?_⟩
  linarith only [hz]
end G109
#check G109.centre
#print axioms G109.centre
