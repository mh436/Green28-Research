import ICube112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem shift_square (b : Bridge U V U W) (h : PairI b p q n d i j S c m l r) (A : ZP) (nt : n≤t) :
    ((W^2-V^2)*A).coeff t=A.coeff (t-2*q)-A.coeff (t-2*p)+
      (read (t-n) d A+read (t-n) (d+2*l) A+read (t-n) (d+2*j) A-
       (read (t-n) i A+read (t-n) (i+2*l) A+read (t-n) (i+2*(l+d)) A)) := by
  obtain ⟨dp,ri,ij,ir,qp,ii,cl,md,st,c2,cp,sd,ne,nj,deg⟩ := param_i b h
  have diff : W^2-V^2=X^(2*q)-X^(2*p)+X^n*six i j d := by
    linear_combination cancel b h.data h.ni
  rw [diff,add_mul,sub_mul,coeff_add,coeff_sub,mul_assoc (X^n),
    mul_comm (X^n),coeff_mul_X_pow',if_pos nt,
    mul_comm (X^(2*q)),coeff_mul_X_pow',if_pos (by omega),
    mul_comm (X^(2*p)),coeff_mul_X_pow',if_pos (by omega),
    six_eval _ l (by omega)]

theorem compare_gap (f : Side U V U W) (hs : First p V) (ht : First q W) :
    Low (min (2*p) (2*q)) (f.F-f.H) := by
  rw [show f.F-f.H=eqpay f-gain f by unfold eqpay gain;ring]
  exact ((gap_pay (charge_eq f) f.raw.u hs.low).mono (min_le_left _ _)).minus
    ((gain_low f ht).mono (min_le_right _ _))

theorem empty_opposite (f : Side U V U W) (hs : First p V) (ht : First q W)
    (lt : q<p) : f.F.coeff (2*q)=0 := by
  have w := gain_id f
  have g := gain_low f ht
  have eq := congrArg (fun P : ZP => P.coeff (2*q)) w
  dsimp only at eq
  have a := ht.pos
  have low : Low (2*q) (W^2) := by rw [sq,two_mul]; exact ht.low.prod ht.low
  have mark : (W^2).coeff (2*q)=1 := by
    rw [sq,two_mul,ht.low.leading ht.low,ht.at_s,one_mul]
  have cube : Low (2*q+q) (W^3) := by rw [pow_succ];exact low.prod ht.low
  rw [mul_comm (U^2),g.head,sq U,coeff_mul_zero,f.raw.u,one_mul,mul_one,coeff_add,
    low.head,mark,one_mul,Side.K,coeff_mul_zero,f.raw.u,one_mul,f.a0,
    (cube.right _) _ (by omega),gain,coeff_sub] at eq
  have z := gap_pay (charge_eq f) f.raw.u hs.low (2*q) (by omega)
  rw [eqpay,coeff_sub] at z
  have := f.bf (2*q)
  have := f.bh (2*q)
  omega
end G112Audit
#check G112Audit.shift_square
#print axioms G112Audit.shift_square
#check G112Audit.compare_gap
#print axioms G112Audit.compare_gap
#check G112Audit.empty_opposite
#print axioms G112Audit.empty_opposite
