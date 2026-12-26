import Start104
noncomputable section
open Polynomial Finset G103.Poly
namespace G104

def nm (t m l : ℤ) (U V : ZP) : ZP :=
 U^3 + C t*(U^2*V) + C m*(U*V^2) - C l*V^3

variable {a : ℝ} {t m l : ℤ} {U V F : ZP} {B : RP}

theorem split_dvd {H P Q R : ZP} (ind : Indep a) (mon : H.Monic)
    (dvd : liftR H ∣ liftR P + C a*liftR Q + C (a^2)*liftR R) :
    H ∣ P ∧ H ∣ Q ∧ H ∣ R := by
  have eq := (modByMonic_eq_zero_iff_dvd (mon.map (Int.castRingHom ℝ))).mpr dvd
  rw [add_modByMonic,add_modByMonic,C_mul',C_mul',smul_modByMonic,smul_modByMonic] at eq
  simp only [liftR,←map_modByMonic _ mon] at eq
  have all (i : ℕ) : (P %ₘ H).coeff i=0 ∧ (Q %ₘ H).coeff i=0 ∧ (R %ₘ H).coeff i=0 := by
    apply ind
    have e := congrArg (fun X : RP => X.coeff i) eq
    simp only [coeff_add,coeff_smul,smul_eq_mul,coeff_map,Int.coe_castRingHom,coeff_zero] at e
    exact e
  rw [← modByMonic_eq_zero_iff_dvd mon,←modByMonic_eq_zero_iff_dvd mon,
      ←modByMonic_eq_zero_iff_dvd mon]
  exact ⟨Polynomial.ext fun i => by rw [(all i).1,coeff_zero],
    Polynomial.ext fun i => by rw [(all i).2.1,coeff_zero],
    Polynomial.ext fun i => by rw [(all i).2.2,coeff_zero]⟩

theorem nm_monic (t m l : ℤ) (hu : U.Monic) (dv : V.natDegree < U.natDegree) :
    (nm t m l U V).Monic := by
  unfold nm
  rw [sub_eq_add_neg,add_assoc,add_assoc]
  apply (hu.pow 3).add_of_left
  apply degree_lt_degree
  rw [natDegree_pow]
  apply lt_of_le_of_lt (natDegree_add_le _ _)
  apply max_lt
  · apply lt_of_le_of_lt (natDegree_C_mul_le _ _)
    apply lt_of_le_of_lt natDegree_mul_le
    rw [natDegree_pow];omega
  apply lt_of_le_of_lt (natDegree_add_le _ _)
  apply max_lt
  · apply lt_of_le_of_lt (natDegree_C_mul_le _ _)
    apply lt_of_le_of_lt natDegree_mul_le
    rw [natDegree_pow];omega
  rw [natDegree_neg]
  apply lt_of_le_of_lt (natDegree_C_mul_le _ _)
  rw [natDegree_pow];omega

theorem norm_relation (rel : a^3-t*a^2+m*a+l=0)
    (eq : (liftR U+C a*liftR V)*B=liftR F) :
    liftR (nm t m l U V) * B =
      liftR (F*U^2+C t*(F*(U*V))+C m*(F*V^2)) +
      C a*liftR (-(F*(U*V))-C t*(F*V^2)) + C (a^2)*liftR (F*V^2) := by
  have rr := congrArg (C : ℝ →+* RP) rel
  simp only [map_add,map_sub,map_mul,map_pow,map_zero] at rr
  simp only [nm,liftR,Polynomial.map_add,Polynomial.map_sub,Polynomial.map_mul,
    Polynomial.map_pow,Polynomial.map_C,Polynomial.map_neg,Int.coe_castRingHom]
  rw [show Polynomial.map (Int.castRingHom ℝ) F = _ from eq.symm]
  simp only [liftR,map_pow]
  linear_combination -(Polynomial.map (Int.castRingHom ℝ) V)^3 * B * rr

theorem norm_pair (rel : a^3-t*a^2+m*a+l=0) (ind : Indep a)
    (hu : U.Monic) (dv : V.natDegree < U.natDegree)
    (eq : (liftR U+C a*liftR V)*B=liftR F) :
    nm t m l U V ∣ F*U^2 ∧ nm t m l U V ∣ F*V^2 := by
  obtain ⟨p,q,r⟩ := split_dvd ind (nm_monic t m l hu dv) ⟨B,(norm_relation rel eq).symm⟩
  have h := dvd_mul_of_dvd_right r (C t)
  have j := dvd_neg.mp ((dvd_sub_left h).mp q)
  exact ⟨(dvd_add_left (dvd_mul_of_dvd_right j (C t))).mp
    ((dvd_add_left (dvd_mul_of_dvd_right r (C m))).mp p),r⟩

theorem split_norm {G L T : ZP} (ng : G≠0) (co : IsRelPrime L T)
    (h : nm t m l (G*L) (G*T) ∣ F*(G*L)^2 ∧ nm t m l (G*L) (G*T) ∣ F*(G*T)^2) :
    G * nm t m l L T ∣ F := by
  have aux (R : ZP) (d : nm t m l (G*L) (G*T) ∣ F*(G*R)^2) :
      G * nm t m l L T ∣ R^2*F := by
    obtain ⟨J,e⟩ := d
    refine ⟨J,?_⟩
    apply mul_left_cancel₀ (pow_ne_zero 2 ng)
    calc
      _ = F*(G*R)^2 := by ring
      _ = _ := by rw [e];unfold nm;ring
  have rel : IsRelPrime (L^2) (T^2) := by
    rw [sq,sq]; exact (co.mul_right co).mul_left (co.mul_right co)
  have d := (dvd_gcd (aux _ h.1) (aux _ h.2)).trans (gcd_mul_right' F (L^2) (T^2)).dvd
  exact d.trans (by simpa using mul_dvd_mul_right (show GCDMonoid.gcd (L^2) (T^2) ∣ (1:ZP) from (gcd_isUnit_iff_isRelPrime.mpr rel).dvd) F)
end G104
