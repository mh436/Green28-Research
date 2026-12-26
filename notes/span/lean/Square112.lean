import Comp112
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110 G111
namespace G112
variable {U V W : ZP} {p q n d i j S : ℕ}

def extra (d t j : ℕ) : ZP :=
    C 2*(1+X^t+X^j)+X^d+C 2*X^(d+t)+X^(d+2*t)+
      C 2*X^(d+j)+C 2*X^(d+t+j)+X^(d+2*j)

theorem squareLong (b : Bridge U V U W) (x : Data U V W p q n d i j S) :
    W^2-X^(2*q) = X^n*extra d (j-i) j := by
  have h := x.pos
  have l := x.ij
  have k := x.di
  have eq := x.endpt
  have nd := x.at_n
  rw [emit (x.back b) b.h.raw.hv h (by omega) (by omega),show S-i=d+(j-i) by omega,
      show q+S=q+(d+j) by omega,nd]
  simp only [extra,two_mul,pow_add]
  norm_num
  ring

theorem longLimit (b : Bridge U V U W) (x : Data U V W p q n d i j S)
    (m : 2*p+j=n) (l : p<i) (one : U.coeff i=1) :
    (delta q U W b.f.b.A).coeff (n+p) ≤ 2*(err p U V*b.f.b.A).coeff (n+p)+1 := by
  have st := x.cut.st
  have h := x.pos
  have ij := x.ij
  have nd := x.at_n
  have eq := x.endpt
  have di := x.di
  have gap : Low i (U-1) := by
    intro k kl
    by_cases z : k=0
    · simp [z,b.f.raw.u]
    rw [coeff_sub,coeff_one,if_neg z,x.gap b (by omega) kl (by omega),sub_zero]
  have non : 0≤((U-1)*b.f.b.A).coeff (p+d) := by
    rw [coeff_mul]
    apply sum_nonneg
    rintro ⟨s,t⟩ a
    change 0≤(U-1).coeff s*b.f.b.A.coeff t
    have r : s+t=p+d := mem_antidiagonal.mp a
    by_cases e : s<i
    · rw [gap s e,zero_mul]
    rw [coeff_sub,coeff_one,if_neg (show s≠0 by omega),sub_zero]
    have := b.f.raw.hu s
    have := b.f.lowBit x.cut.hs (show t<p by omega)
    exact mul_nonneg (by omega) (by omega)
  have v := spare b x m l one (show 0<j-i by omega)
    ((x.form _).mpr (by omega))
  have w := spare b x m l one (show 0<d+(j-i) by omega)
    ((x.form _).mpr (by omega))
  have t (k : ℕ) (a : 0<k) : 0≤read p k b.f.b.A ∧ read p k b.f.b.A≤1 := by
    by_cases e : k≤p
    · rw [read_at _ e]
      have := b.f.lowBit x.cut.hs (show p-k<p by omega)
      omega
    rw [read_lt _ (by omega)]
    omega
  rw [G111.delta,payShort b x m l one,squareLong b x,mul_assoc,coeff_sub,coeff_C_mul,
    mul_comm (X^(2*q)),coeff_mul_X_pow',if_pos (show 2*q≤n+p by omega),
    show n+p-2*q=p+d by omega,Nat.add_comm n p,mul_comm (X^n),coeff_mul_X_pow]
  simp only [extra,add_mul,mul_assoc (C (2:ℤ)),one_mul,coeff_add,coeff_C_mul,
    show ∀ (k : ℕ) (P : ZP) (m : ℕ), (X^k*P).coeff m=read m k P from fun _ _ _ => rfl]
  rw [read_lt _ (show p<j by omega),read_lt _ (show p<d+j by omega),
    read_lt _ (show p<d+(j-i)+j by omega),read_lt _ (show p<d+2*j by omega)]
  have lo := t d h
  have up := t (d+2*(j-i)) (by omega)
  omega
end G112
#check G112.longLimit
#print axioms G112.longLimit
