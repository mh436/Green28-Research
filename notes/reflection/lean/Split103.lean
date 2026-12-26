import Divide103
noncomputable section
open Polynomial Finset
namespace G103.Poly

variable {a : ℝ} {U V F G L T : ZP} {B : RP}

theorem pal_factor (bits : Bits U) (u0 : U.coeff 0 = 1) (pal : reflect U.natDegree U=U)
    (e : U = G*L) :
    reflect G.natDegree G = G ∧ reflect L.natDegree L = L := by
  have nz : U ≠ 0 := by intro ne;rw [ne,coeff_zero] at u0;contradiction
  have n := mul_ne_zero_iff.mp (e.symm ▸ nz : G*L ≠ 0)
  have deg : U.natDegree = G.natDegree+L.natDegree := by rw [e,natDegree_mul n.1 n.2]
  let A := reflect G.natDegree G*L
  have p : Bits A := flip_bits le_rfl le_rfl (by rw [← e];exact bits)
  have q : Bits (reflect U.natDegree A) := by
    intro i
    rw [coeff_reflect];apply p
  have eq : A*reflect U.natDegree A = U*U := by
    rw [deg, show A=reflect G.natDegree G*L from rfl,flip_autocorr le_rfl le_rfl,← e,←deg,pal]
  have f := (pair_unique p q bits u0 eq).1
  have gs := mul_right_cancel₀ n.2 (f.trans e)
  have flip : reflect G.natDegree G * reflect L.natDegree L = G*L := by
    rw [←reflect_mul G L le_rfl le_rfl,←e,←deg,pal]
  rw [gs] at flip
  exact ⟨gs,mul_left_cancel₀ n.1 flip⟩

theorem remove (g0 : G ≠ 0) (cop : IsRelPrime L T)
    (dvd : N (G*L) (G*T) ∣ F*(G*L)^2) : N L T ∣ F := by
  have co : IsRelPrime (N L T) L := by
    intro Z hz zl
    have p : Z ∣ L^3 + L*T^2 := dvd_add (dvd_pow zl (by decide)) (dvd_mul_of_dvd_left zl _)
    have zt : Z ∣ T^3 := (dvd_add_right p).mp hz
    rw [pow_succ,sq] at zt
    exact ((cop.mul_right cop).mul_right cop) zl zt
  obtain ⟨J,eq⟩ := dvd
  apply (co.mul_right co).dvd_of_dvd_mul_right
  refine ⟨G*J,?_⟩
  apply mul_left_cancel₀ (pow_ne_zero 2 g0)
  calc
    _ = F*(G*L)^2 := by ring
    _ = _ := by rw [eq];unfold N;ring

structure Split (U V F : ZP) where
  G : ZP
  L : ZP
  T : ZP
  E : ZP
  g0 : G ≠ 0
  u : U = G*L
  v : V = G*T
  f : F = N L T * E
  deg : U.natDegree = G.natDegree + L.natDegree
  degT : T.natDegree ≤ L.natDegree
  palG : reflect G.natDegree G=G
  palL : reflect L.natDegree L=L

theorem split_exists (ha : Root a) (hu : Bits U) (u0 : U.coeff 0=1)
    (pal : reflect U.natDegree U=U)
    (dv : V.natDegree < U.natDegree)
    (eq : (liftR U+C a*liftR V)*B=liftR F) : Nonempty (Split U V F) := by
  have nz : U ≠ 0 := by intro ne;rw [ne,coeff_zero] at u0;contradiction
  have mon : U.Monic := by
    apply monic_of_natDegree_le_of_coeff_eq_one U.natDegree le_rfl
    exact (hu _).resolve_left (by rw [← leadingCoeff,leadingCoeff_eq_zero];exact nz)
  obtain ⟨L,T,u,v,co⟩ := _root_.extract_gcd U V
  let G := GCDMonoid.gcd U V
  have n := mul_ne_zero_iff.mp (show G*L ≠ 0 by rw [show G*L=U from u.symm];exact nz)
  obtain ⟨p,q⟩ := pal_factor hu u0 pal u
  have deg : U.natDegree = G.natDegree+L.natDegree := by
    rw [u,natDegree_mul n.1 n.2]
  have dT : T.natDegree ≤ L.natDegree := by
    by_cases t : T=0
    · simp [t]
    rw [v,natDegree_mul n.1 t,deg] at dv
    exact le_of_lt (Nat.lt_of_add_lt_add_left dv)
  have d := norm_dvd ha mon dv eq
  have d' : N (G*L) (G*T) ∣ F*(G*L)^2 := by
    rw [show G*L=U from u.symm,show G*T=V from v.symm];exact d
  obtain ⟨E,e⟩ := remove n.1 (gcd_isUnit_iff_isRelPrime.mp co) d'
  exact ⟨⟨G,L,T,E,n.1,u,v,e,deg,dT,p,q⟩⟩
end G103.Poly
