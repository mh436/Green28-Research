import ThirdPartner
import Coordinates19
noncomputable section
open Finset Polynomial Green28 Green28R17 Green28R18
namespace Green28R20

theorem real_discriminant {u : ℝ} {T N : ℤ} (irr : NoRat u) (q : u^2=(T:ℝ)*u-N) :
    1<T^2-4*N := by
  let D:=T^2-4*N
  have eq : ((T:ℝ)-2*u)^2=(D:ℝ):=by dsimp [D];push_cast;nlinarith only [q]
  have dz : 0≤D:=by exact_mod_cast (show (0:ℝ)≤D by rw [←eq];exact sq_nonneg _)
  change 1<D
  by_contra! small
  rcases (show D=0 ∨ D=1 by omega) with e|e
  · rw [e,Int.cast_zero] at eq
    have z:=sq_eq_zero_iff.mp eq
    exact irr ((T:ℚ)/2) (by push_cast;linarith only [z])
  · rw [e,Int.cast_one] at eq
    have prod : ((T:ℝ)-2*u-1)*((T:ℝ)-2*u+1)=0:=by nlinarith only [eq]
    rcases mul_eq_zero.mp prod with z|z
    · exact irr (((T:ℚ)-1)/2) (by push_cast;linarith only [z])
    · exact irr (((T:ℚ)+1)/2) (by push_cast;linarith only [z])

/-- Integer coordinates in the power basis 1,u. -/
def quadraticOrder (u : ℝ) (T N : ℤ) (q : u^2=(T:ℝ)*u-N) : Subring ℝ where
  carrier:={x|∃ a b:ℤ,x=(a:ℝ)+(b:ℝ)*u}
  zero_mem':=⟨0,0,by simp⟩
  one_mem':=⟨1,0,by simp⟩
  add_mem':=by rintro _ _ ⟨a,b,rfl⟩ ⟨c,d,rfl⟩;exact ⟨a+c,b+d,by push_cast;ring⟩
  neg_mem':=by rintro _ ⟨a,b,rfl⟩;exact ⟨-a,-b,by push_cast;ring⟩
  mul_mem':=by
    rintro _ _ ⟨a,b,rfl⟩ ⟨c,d,rfl⟩
    refine ⟨a*c-b*d*N,a*d+b*c+b*d*T,?_⟩
    push_cast
    calc
      _=(a:ℝ)*c+((a:ℝ)*d+(b:ℝ)*c)*u+(b:ℝ)*d*u^2 := by ring
      _=_ := by rw [q];ring

theorem flipped_coordinates {A B : Poly} {t} (P : Single A B t) {T N : ℤ}
    (q : (A.coeff t)^2=(T:ℝ)*A.coeff t-N) (j : ℕ) :
    ∃ a b : ℤ,(A.reverse*B).coeff j=(a:ℝ)+(b:ℝ)*A.coeff t := by
  let S:=quadraticOrder (A.coeff t) T N q
  have u : A.coeff t∈S:=⟨0,1,by simp⟩
  have a (i : ℕ) : A.coeff i∈S:=by
    by_cases k : i=t
    · exact k ▸ u
    by_cases zero : A.coeff i=0
    · exact zero ▸ S.zero_mem
    exact (P.away k zero) ▸ S.one_mem
  change (A.reverse*B).coeff j∈S
  rw [coeff_mul]
  apply S.sum_mem
  intro i _
  exact S.mul_mem (by rw [coeff_reverse];exact a _) (P.cofactor_coeff_in_ring S u _)
end Green28R20
