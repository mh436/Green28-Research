import FlipCoefficients20
import FlipEnergy20
import FlipImpossible20
import TraceRigidity20
noncomputable section
open Finset Polynomial Green28 Green28R17 Green28R18 Green28R19
namespace Green28R20

/-- The entire cofactor is unrestricted here. -/
theorem normalized_not_quadratic {A B : Poly} {t} (P : Single A B t) (T N : ℤ)
    (q : (A.coeff t)^2=(T:ℝ)*A.coeff t-N) : False := by
  let G:=A.reverse*B
  let n:=A.natDegree+B.natDegree+1
  have irr:=fractional_irrational P
  have eng:=flip_energy_zero A B P.bits
  have defect : (∑ i∈range n,G.coeff i*(G.coeff i-1))=0:=by
    convert eng using 1
    apply sum_congr rfl
    intro i _
    dsimp [G]
    ring
  have all:=quadratic_trace_rigid (range n) G.coeff irr q (real_discriminant irr q)
    (fun i _=>flipped_coordinates P q i) defect
  apply no_binary_flip P
  intro i
  by_cases small : i<n
  · exact all i (mem_range.mpr small)
  · left
    apply coeff_eq_zero_of_natDegree_lt
    have le:=natDegree_mul_le (p:=A.reverse) (q:=B)
    have a:=reverse_natDegree_le A
    dsimp [n] at small
    omega

theorem single_fraction_not_quadratic {A B : Poly} {t : ℕ} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B)) (sole : fracs A={t}) (T N : ℤ) :
    (A.coeff t)^2≠(T:ℝ)*A.coeff t-N := by
  obtain ⟨a,b,U,V,su,_,N'⟩:=split_lowest ma mb ha hb bits
  have inj : Function.Injective (a+·):=fun _ _ e=>Nat.add_left_cancel e
  have one : (fracs A).card=1:=by rw [sole,card_singleton]
  rw [←su,fracs_shift,card_image_of_injective _ inj] at one
  obtain ⟨k,ok⟩:=card_eq_one.mp one
  have et : a+k=t:=by simpa [←su,fracs_shift,ok] using sole
  have ct : A.coeff t=U.coeff k:=by rw [←su,←et,coeff_X_pow_mul',if_pos (by omega),show a+k-a=k by omega]
  rw [ct]
  exact normalized_not_quadratic (show Single U V k from ⟨N',ok⟩) T N

/-- Four different values, allowing any number of unit entries, gaps and degrees. -/
theorem four_fractional_values {A B : Poly} (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B)
    (bits : Binary (A*B)) (one : (fracs A).card=1) : 4≤(weightValues B).card := by
  have base:=(single_fraction_obstructions ma mb ha hb bits one).2.1
  by_contra! small
  have three : (weightValues B).card=3:=by omega
  obtain ⟨a,b,U,V,su,sv,N⟩:=split_lowest ma mb ha hb bits
  have inj : Function.Injective (a+·):=fun _ _ e=>Nat.add_left_cancel e
  rw [←su,fracs_shift,card_image_of_injective _ inj] at one
  rw [←sv,weightValues_shift] at three
  obtain ⟨t,ok⟩:=card_eq_one.mp one
  have P : Single U V t:=⟨N,ok⟩
  obtain ⟨T,D,q⟩:=three_value_quadratic P three
  exact normalized_not_quadratic P T D q

theorem four_fractional_values_right {A B : Poly} (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B)
    (bits : Binary (A*B)) (one : (fracs B).card=1) : 4≤(weightValues A).card :=
  four_fractional_values mb ma hb ha (by rwa [mul_comm]) one
end Green28R20
