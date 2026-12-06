import FlipEnergy20
import QuadraticExclusion20

noncomputable section
open Finset Polynomial Green28 Green28R17
namespace Green28R21

def bitZ (P : ℤ[X]) : Prop := ∀i,P.coeff i=0 ∨ P.coeff i=1

theorem bitZ_map {P : ℤ[X]} : Binary (asReal P) ↔ bitZ P := by
  constructor
  · intro h i
    have hi:=h i
    simpa [asReal,coeff_map] using hi
  · intro h i
    rcases h i with z|o <;> simp_all [asReal,coeff_map]

theorem flip_integer {H D : ℤ[X]} (bits : bitZ (H*D)) : bitZ (H.reverse*D) := by
  let f:=Int.castRingHom ℝ
  let J:=H.reverse*D
  let n:=(H.map f).natDegree+(D.map f).natDegree+1
  have hm : H.reverse.map f=(H.map f).reverse:=by
    ext i;rw [coeff_map,coeff_reverse,coeff_reverse,coeff_map,natDegree_map_eq_of_injective (f:=f) Int.cast_injective]
  have bz : Binary (H.map f*D.map f):=by simpa [f,asReal] using bitZ_map.mpr bits
  have he:=Green28R20.flip_energy_zero _ _ bz
  have eq : (∑i∈range n,((J.coeff i)^2-J.coeff i))=0:=by
    have e (i) : ((H.map f).reverse*D.map f).coeff i=(J.coeff i:ℝ):=by
      rw [←hm,←Polynomial.map_mul,coeff_map];rfl
    simp only [e] at he
    exact_mod_cast he
  have nn (i : ℕ) : 0≤(J.coeff i)^2-J.coeff i:=by
    by_cases z : J.coeff i≤0
    · nlinarith only [z,sq_nonneg (J.coeff i)]
    · have q:=mul_nonneg (show 0≤J.coeff i by omega) (show 0≤J.coeff i-1 by omega)
      nlinarith only [q]
  intro i
  by_cases hi : i<n
  · have zi:=(sum_eq_zero_iff_of_nonneg (fun i _=>nn i)).mp eq i (mem_range.mpr hi)
    have p : J.coeff i*(J.coeff i-1)=0:=by nlinarith only [zi]
    exact (mul_eq_zero.mp p).imp_right sub_eq_zero.mp
  · left;apply coeff_eq_zero_of_natDegree_lt
    have :=natDegree_mul_le (p:=H.reverse) (q:=D)
    have :=reverse_natDegree_le H
    dsimp [n] at hi
    rw [natDegree_map_eq_of_injective (f:=f) Int.cast_injective,natDegree_map_eq_of_injective (f:=f) Int.cast_injective] at hi
    omega

theorem first_mul {R : Type*} [Ring R] (W C : R[X]) (j : ℕ) (hz : ∀ i<j,W.coeff i=0) :
    (W*C).coeff j=W.coeff j*C.coeff 0 := by
  rw [coeff_mul]
  rw [Finset.sum_eq_single (j,0)]
  · rintro ⟨i,k⟩ m ne
    have e:=mem_antidiagonal.mp m
    have lt : i<j:=by by_contra! h;apply ne;exact Prod.ext (by dsimp at *;omega) (by dsimp at *;omega)
    simp [hz i lt]
  · simp

theorem power_gap (P R D : ℤ[X]) (j n : ℕ) (p0 : P.coeff 0=1)
    (r0 : R.coeff 0=1) (d0 : D.coeff 0=1) (same : ∀ i<j,P.coeff i=R.coeff i) :
    (P^n*D).coeff j-(R^n*D).coeff j=(n:ℤ)*(P.coeff j-R.coeff j) := by
  have form (k : ℕ) : ∃ E : ℤ[X],P^k-R^k=(P-R)*E ∧ E.coeff 0=k := by
    induction k with
    | zero => exact ⟨0,by simp,by simp⟩
    | succ k ih =>
      obtain ⟨E,eq,c⟩:=ih
      refine ⟨P^k+R*E,?_,?_⟩
      · calc
          _=(P-R)*P^k+R*(P^k-R^k) := by simp only [pow_succ];ring
          _=_ := by rw [eq];ring
      · have cp : (P^k).coeff 0=1:=by
          change (constantCoeff : ℤ[X] →+* ℤ) (P^k)=1
          rw [map_pow];change P.coeff 0^k=1;rw [p0,one_pow]
        rw [coeff_add,mul_coeff_zero,cp,r0,c];push_cast;ring
  obtain ⟨E,eq,c⟩:=form n
  have hz (i) (hi : i<j) : (P-R).coeff i=0:=by simp [same i hi]
  rw [←coeff_sub,←sub_mul,eq,mul_assoc,first_mul _ _ j hz,mul_coeff_zero,c,d0,coeff_sub]
  ring

end Green28R21
