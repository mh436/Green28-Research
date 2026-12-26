import LateBase112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
theorem first_cubic (f : Side U V U W) (hs : First p V) (ht : First q W)
    (st : p≤q) (gap : Low (p+1) (U-1)) (small : t<4*p) :
    (f.H-f.F).coeff t=((W^2-V^2)*lag f).coeff t + ((W^3-V^3)*f.b.A).coeff t := by
  have root := f.swap'
  have act0 := f.b.aa
  simp only [norm,nm] at root act0
  norm_num at root act0
  have l2 : Low (p+p) (W^2-V^2) := by
    rw [sq,sq]
    exact ((ht.low.mono st).prod (ht.low.mono st)).minus (hs.low.prod hs.low)
  have l3 : Low (p+p+p) (W^3-V^3) := by
    rw [show W^3=W*W*W by ring,show V^3=V*V*V by ring]
    exact (((ht.low.mono st).prod (ht.low.mono st)).prod (ht.low.mono st)).minus
      ((hs.low.prod hs.low).prod hs.low)
  let Z := f.H-f.F-((W^2-V^2)*lag f+(W^3-V^3)*f.b.A)
  have eq : Z * U^2 =
      ((W^2-V^2)*U*(U-1)*(U-1)-(W^3-V^3)*(U-1)*(U+1))*f.b.A := by
    dsimp only [Z,lag]
    linear_combination root + act0
  have l : Low (4*p) Z := by
    apply Low.strip _ (show (U^2).coeff 0=1 by rw [sq,coeff_mul_zero,f.raw.u,one_mul])
    rw [eq]
    exact (((((l2.right _).prod gap).prod gap).mono (by omega)).minus
      (((l3.prod gap).right _).mono (by omega))).right _
  have g := l t small
  rwa [show Z=f.H-f.F-((W^2-V^2)*lag f+(W^3-V^3)*f.b.A) from rfl,coeff_sub,
    sub_eq_zero,coeff_add] at g

theorem third_money (b : Bridge U V U W) (h : LateCase b p q n d i j S)
    (tp : t<p) :
    -1≤read (3*p+t) (2*q) (lag b.f)-(lag b.f).coeff (p+t)+
       (six i j d*lag b.f).coeff (p+t-i)+
       (W^3*b.f.b.A).coeff (3*p+t)-(V^3*b.f.b.A).coeff (3*p+t) := by
  have lt := h.budget
  have di := h.data.di
  have ij := h.data.ij
  have n0 := h.align
  have eq := first_cubic b.f h.data.cut.hs h.data.cut.ht h.data.cut.st.le h.gap
    (show 3*p+t<4*p by omega)
  have al : W^2-V^2=X^(2*q)-X^(2*p)+X^n*six i j d := by
    linear_combination cancel b h.data h.align
  rw [al,add_mul,sub_mul,sub_mul,coeff_add,coeff_sub,coeff_sub,
      mul_assoc (X^n),mul_comm (X^n),coeff_mul_X_pow',if_pos (show n≤3*p+t by omega),
      show 3*p+t-n=p+t-i by omega,mul_comm (X^(2*p)),coeff_mul_X_pow',
      if_pos (show 2*p≤3*p+t by omega),show 3*p+t-2*p=p+t by omega,coeff_sub] at eq
  unfold G105.read
  have := b.f.bh (3*p+t)
  have := b.f.bf (3*p+t)
  omega

theorem six_eval (P : ZP) (l : ℕ) (eq : j-i=l) :
    (six i j d*P).coeff t=read t d P+read t (d+2*l) P+read t (d+2*j) P-
       (read t i P+read t (i+2*l) P+read t (i+2*(l+d)) P) := by
  rw [six,eq]
  simp only [sub_mul,add_mul,coeff_add,coeff_sub,G105.read]
end G112Audit
#check G112Audit.first_cubic
#print axioms G112Audit.first_cubic
#check G112Audit.third_money
#print axioms G112Audit.third_money
#check G112Audit.six_eval
#print axioms G112Audit.six_eval
