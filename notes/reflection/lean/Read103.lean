import Totals103
noncomputable section
open Polynomial Finset G103.Algebra
namespace G103.Poly
variable {a : ℝ} {U V F : ZP} {B : RP}

theorem reading (ha : Root a) (eq : (liftR U+C a*liftR V)*B=liftR F)
    (hn : N U V ≠ 0) (D Z Y X : ZP) (hz : N U V*Z=F*(U^2*D))
    (hy : N U V*Y=F*(U*V*D)) (hx : N U V*X=F*(V^2*D)) (i : ℕ) :
    (Z.coeff i:ℝ)-a*Y.coeff i+(1+a^2)*X.coeff i=(liftR D*B).coeff i := by
  have n : liftR (N U V) ≠ 0 := by
    intro e
    apply hn
    apply Polynomial.map_injective (Int.castRingHom ℝ) (by exact Int.cast_injective)
    rw [Polynomial.map_zero]; exact e
  have ez := congrArg liftR hz
  have ey := congrArg liftR hy
  have ex := congrArg liftR hx
  have self (A B : ZP) : liftR (A*B)=liftR A*liftR B := by simp [liftR]
  have power (A : ZP) : liftR (A^2)=liftR A^2 := by simp [liftR]
  simp only [self,power] at ez ey ex
  have v : liftR Z-C a*liftR Y+C (1+a^2)*liftR X=liftR D*B := by
    apply mul_left_cancel₀ n
    calc
      _ = liftR (N U V)*liftR Z-C a*(liftR (N U V)*liftR Y)+
          C (1+a^2)*(liftR (N U V)*liftR X) := by ring
      _ = liftR D*(liftR F*K2 a (liftR U) (liftR V)) := by rw [ez,ey,ex];unfold K2;ring
      _ = _ := by rw [←key_equation ha eq];ring
  rw [←v,coeff_add,coeff_sub,coeff_C_mul,coeff_C_mul,lift_coeff,lift_coeff,lift_coeff]

namespace Split
variable (s : Split U V F)
theorem read_y (ha : Root a) (eq : (liftR U+C a*liftR V)*B=liftR F)
    (hn : N U V ≠ 0) (i : ℕ) : (s.ten i).y a=(liftR V*B).coeff i := by
  apply reading ha eq hn V (s.column (1,0)) (s.column (2,0)) (s.column (3,0)) _ _ _ i
  all_goals
    rw [s.scaled (by simp [exps])]
    apply congrArg (F*·)
    norm_num [mono] <;> ring

theorem read_w (ha : Root a) (eq : (liftR U+C a*liftR V)*B=liftR F)
    (hn : N U V ≠ 0) (i : ℕ) :
    (s.ten i).w a=(liftR (reflect U.natDegree V)*B).coeff i := by
  apply reading ha eq hn (reflect U.natDegree V) (s.column (0,1)) (s.column (1,1))
    (s.column (2,1)) _ _ _ i
  all_goals
    rw [s.scaled (by simp [exps])]
    norm_num [mono,W]
end Split
end G103.Poly
