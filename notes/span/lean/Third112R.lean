import Ledger112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

theorem cube_floor {P A : ZP} (l : Low d P)
    (gap : Low (q+1) (U-1)) (small : t<S) (limit : t<3*d) (stop : t≤q+d) :
    ((1+P+X^S)^3*((2-U)*A)).coeff t =
     ((2-U)*A).coeff t + 3*((P+P^2)*A).coeff t := by
  let B := (2-U)*A
  let C := (1+P+X^S)^2+(1+P+X^S)*(1+P)+(1+P)^2
  have hi : Low (t+1) ((1+P+X^S)^3-(1+Polynomial.C (3:ℤ)*(P+P^2))) := by
    rw [show (1+P+X^S)^3-(1+Polynomial.C (3:ℤ)*(P+P^2))= X^S*C+P*P*P by
      dsimp only [C];norm_num;ring]
    exact (((lowX S).right C).mono (by omega)).plus (((l.prod l).prod l).mono (by omega))
  have z := (hi.right B) t (by omega)
  rw [sub_mul,coeff_sub,sub_eq_zero,add_mul,one_mul,coeff_add,mul_assoc (Polynomial.C (3:ℤ)),
    coeff_C_mul] at z
  have gapA : Low (q+1) (B-A) := by
    rw [show B-A=(1-U)*A by dsimp only [B];ring]
    exact (G105.gap gap).right _
  have pw : Low d (P+P^2) := by rw [sq];exact l.plus (l.right P)
  have h := (pw.prod gapA) t (by omega)
  rw [mul_sub,coeff_sub,sub_eq_zero] at h
  rw [h] at z
  exact z

theorem cube_eval {A : ZP} (ab : e<i) (ij : i<j) :
    let P : ZP := X^d + X^(d+(j-i))
    ((P+P^2)*A).coeff (2*d+(j-e)) =
     (A.coeff (d+(i-e))+A.coeff (i-e)+read (i-e) (j-i) A)+
     (A.coeff (d+(j-e))+A.coeff (j-e)+A.coeff (i-e)) := by
  intro P
  rw [show P+P^2=X^d+X^(d+(j-i))+X^(2*d)+X^(2*d+(j-i))+X^(2*d+(j-i))+
         X^(2*d+(j-i)+(j-i)) by dsimp only [P];simp only [two_mul,pow_add];ring]
  simp only [add_mul,coeff_add,
    show ∀ (k : ℕ) (P : ZP) (m : ℕ), (X^k*P).coeff m=read m k P from fun _ _ _ => rfl]
  rw [read_at _ (show d≤2*d+(j-e) by omega),read_at _ (show d+(j-i)≤2*d+(j-e) by omega),
    read_at _ (show 2*d≤2*d+(j-e) by omega),read_at _ (show 2*d+(j-i)≤2*d+(j-e) by omega),
    show 2*d+(j-e)-d=d+(j-e) by omega,show 2*d+(j-e)-(d+(j-i))=d+(i-e) by omega,
    show 2*d+(j-e)-2*d=j-e by omega,show 2*d+(j-e)-(2*d+(j-i))=i-e by omega]
  rcases le_or_gt (j-i) (i-e) with f|f
  · rw [read_at _ (by omega),read_at _ f,
        show 2*d+(j-e)-(2*d+(j-i)+(j-i))=i-e-(j-i) by omega]
    ring
  rw [read_lt _ (by omega),read_lt _ f]
  ring
end G112Audit
#check G112Audit.cube_floor
#print axioms G112Audit.cube_floor
#check G112Audit.cube_eval
#print axioms G112Audit.cube_eval
