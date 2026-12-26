import Mirror103
noncomputable section
open Polynomial Finset
namespace G103.Poly

abbrev liftR (P : ZP) := Polynomial.map (Int.castRingHom ℝ) P
@[simp] theorem lift_coeff (P : ZP) (i : ℕ) : (liftR P).coeff i = (P.coeff i:ℝ) := by
  simp [liftR,coeff_map]
def N (U V : ZP) := U^3+U*V^2+V^3
def K2 (a : ℝ) (U V : RP) := U^2-C a*(U*V)+C (1+a^2)*V^2

variable {a : ℝ} {U V F : ZP} {B : RP}
theorem norm_mul (h : Root a) (U V : RP) :
    (U+C a*V) * K2 a U V = U^3+U*V^2+V^3 := by
  have e : C a ^3 + (C a:RP) = 1 := by rw [←map_pow,←map_add,h.cubic,map_one]
  unfold K2
  rw [map_add,map_one,map_pow]
  calc
    _ = U^3+U*V^2+(C a^3+C a)*V^3 := by ring
    _ = _ := by rw [e,one_mul]

theorem norm_monic (hu : U.Monic) (dv : V.natDegree < U.natDegree) : (N U V).Monic := by
  unfold N
  rw [add_assoc]
  apply (hu.pow 3).add_of_left
  apply degree_lt_degree
  rw [natDegree_pow]
  have hv := natDegree_mul_le (p:=U) (q:=V^2)
  have hs := natDegree_add_le (U*V^2) (V^3)
  rw [natDegree_pow] at hv hs
  omega

theorem break_dvd {N P Q R : ZP} (h : Root a) (mon : N.Monic)
    (dvd : liftR N ∣ liftR P + C a*liftR Q + C (a^2)*liftR R) :
    N ∣ P ∧ N ∣ Q ∧ N ∣ R := by
  have eq := (modByMonic_eq_zero_iff_dvd (mon.map (Int.castRingHom ℝ))).mpr dvd
  rw [add_modByMonic,add_modByMonic,C_mul',C_mul',smul_modByMonic,smul_modByMonic] at eq
  simp only [liftR,←map_modByMonic _ mon] at eq
  have all (i : ℕ) : (P %ₘ N).coeff i=0 ∧ (Q %ₘ N).coeff i=0 ∧ (R %ₘ N).coeff i=0 := by
    apply independent3 h
    have e := congrArg (fun X : RP => X.coeff i) eq
    simp only [coeff_add,coeff_smul,smul_eq_mul,coeff_map,Int.coe_castRingHom,coeff_zero] at e
    linarith only [e]
  rw [← modByMonic_eq_zero_iff_dvd mon,←modByMonic_eq_zero_iff_dvd mon,
      ←modByMonic_eq_zero_iff_dvd mon]
  exact ⟨Polynomial.ext fun i => by rw [(all i).1,coeff_zero],
    Polynomial.ext fun i => by rw [(all i).2.1,coeff_zero],
    Polynomial.ext fun i => by rw [(all i).2.2,coeff_zero]⟩

theorem key_equation (ha : Root a)
    (eq : (liftR U+C a*liftR V)*B=liftR F) :
    liftR (N U V) * B = liftR F * K2 a (liftR U) (liftR V) := by
  rw [← eq]
  simp only [N,liftR,Polynomial.map_add,Polynomial.map_mul,Polynomial.map_pow]
  rw [← norm_mul ha]
  ring

theorem norm_dvd (ha : Root a) (hu : U.Monic) (dv : V.natDegree < U.natDegree)
    (eq : (liftR U+C a*liftR V)*B=liftR F) :
    N U V ∣ F*U^2 := by
  have d : liftR (N U V) ∣ liftR (F*(U^2+V^2)) + C a*liftR (-(F*(U*V))) +
      C (a^2)*liftR (F*V^2) := by
    refine ⟨B,?_⟩
    rw [key_equation ha eq]
    simp only [liftR,Polynomial.map_add,Polynomial.map_mul,Polynomial.map_pow,Polynomial.map_neg,
      K2,map_add,map_one,map_pow]
    ring
  obtain ⟨p,_,r⟩ := break_dvd ha (norm_monic hu dv) d
  rw [mul_add] at p
  exact (dvd_add_left r).mp p

end G103.Poly
