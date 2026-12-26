import Norm104
import Order104
noncomputable section
open Polynomial Finset G103.Poly
namespace G104

def cofac (a : ℝ) (t m : ℤ) (A P Q : ZP) :=
  liftR A + C ((t:ℝ)-a)*liftR P + C ((m:ℝ)-t*a+a^2)*liftR Q

structure Table (t m l : ℤ) (a : ℝ) (U V F : ZP) (B : RP) where
  A : ZP
  P : ZP
  Q : ZP
  aa : nm t m l U V * A = F * U^2
  pp : nm t m l U V * P = F * (U*V)
  qq : nm t m l U V * Q = F * V^2
  b : B = cofac a t m A P Q

variable {a : ℝ} {t m l : ℤ} {U V F : ZP} {B : RP}

theorem mkTable (rel : a^3-t*a^2+m*a+l=0) (ind : Indep a)
    (hu : U.Monic) (dv : V.natDegree < U.natDegree)
    (eq : (liftR U+C a*liftR V)*B=liftR F) : Nonempty (Table t m l a U V F B) := by
  have mm := nm_monic t m l hu dv
  obtain ⟨p,q,r⟩ := split_dvd ind mm ⟨B,(norm_relation rel eq).symm⟩
  have j := dvd_neg.mp ((dvd_sub_left (dvd_mul_of_dvd_right r (C t))).mp q)
  obtain ⟨A,aa⟩ := (dvd_add_left (dvd_mul_of_dvd_right j (C t))).mp
    ((dvd_add_left (dvd_mul_of_dvd_right r (C m))).mp p)
  obtain ⟨P,pp⟩ := j
  obtain ⟨Q,qq⟩ := r
  refine ⟨⟨A,P,Q,aa.symm,pp.symm,qq.symm,?_⟩⟩
  apply mul_left_cancel₀ (mm.map (Int.castRingHom ℝ)).ne_zero
  rw [norm_relation rel eq,aa,pp,qq]
  simp only [cofac,liftR,Polynomial.map_add,Polynomial.map_sub,Polynomial.map_mul,
    Polynomial.map_C,Polynomial.map_neg,Int.coe_castRingHom,map_sub,map_add,map_mul,map_pow]
  ring

theorem Table.entry (b : Table t m l a U V F B) (i : ℕ) :
    B.coeff i=b.A.coeff i+((t:ℝ)-a)*b.P.coeff i+((m:ℝ)-t*a+a^2)*b.Q.coeff i := by
  conv => lhs; rw [b.b]
  simp only [cofac,coeff_add,coeff_C_mul,lift_coeff]

theorem coeff_mul_zero {R : Type} [CommRing R] (P Q : R[X]) :
    (P*Q).coeff 0 = P.coeff 0 * Q.coeff 0 := by
  rw [coeff_zero_eq_eval_zero,eval_mul,←coeff_zero_eq_eval_zero,←coeff_zero_eq_eval_zero]
theorem n0 (t m l : ℤ) (u : U.coeff 0=1) (v : V.coeff 0=0) :
    (nm t m l U V).coeff 0=1 := by
  simp only [nm,coeff_zero_eq_eval_zero,eval_add,eval_mul,eval_C,eval_pow,eval_sub]
  simp [←coeff_zero_eq_eval_zero,u,v]

theorem table_order {p : ℕ} (b : Table t m l a U V F B)
    (u : U.coeff 0=1) (v : V.coeff 0=0) (f : F.coeff 0=1)
    (vp : V.coeff p=1) (lo : Low p V) :
    Low p b.P ∧ b.P.coeff p=1 ∧ Low (p+p) b.Q ∧ b.Q.coeff (p+p)=1 ∧ b.A.coeff 0=1 := by
  have z := n0 t m l u v
  have h := b.pp
  have i := b.qq
  rw [mul_comm _ b.P,mul_comm U,mul_comm F, mul_assoc] at h
  rw [mul_comm _ b.Q,mul_comm F,sq] at i
  have pp : Low p b.P := by
    apply Low.strip _ z
    rw [h];exact lo.right _
  have qq : Low (p+p) b.Q := by
    apply Low.strip _ z
    rw [i];exact (lo.prod lo).right _
  have f0 : (U*F).coeff 0=1 := by rw [coeff_mul_zero,u,f,one_mul]
  have l1 := congrArg (fun X : ZP => X.coeff p) h
  have l2 := congrArg (fun X : ZP => X.coeff (p+p)) i
  have l3 := congrArg (fun X : ZP => X.coeff 0) b.aa
  simp only [pp.head,lo.head,z,vp,f0,mul_one] at l1
  simp only [qq.head,(lo.prod lo).head,lo.leading lo,z,vp,f,mul_one] at l2
  simp only [sq,coeff_mul_zero,z,u,f,one_mul] at l3
  exact ⟨pp,l1,qq,l2,l3⟩
end G104
