import Ordered112
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110 G111
namespace G112
variable {U V W : ZP} {p q n d i j S t : ℕ}

theorem spare (b : Bridge U V U W) (x : Data U V W p q n d i j S)
    (m : 2*p+j=n) (l : p<i) (one : U.coeff i=1) (pos : 0<t)
    (v : V.coeff (p+(i+t))=1) : read p t b.f.b.A=0 := by
  by_cases h : t≤p
  · rw [read_at _ h]
    rcases b.f.lowBit x.cut.hs (show p-t<p by omega) with z|⟨_,z⟩
    · exact z
    have ij := x.ij
    have r := twoCells b.f.raw.am b.f.raw.hb b.f.raw.bin
      (show i+2*p=p+(i+t)+(p-t) by omega) (show i≠p+(i+t) by omega)
    have uy := b.f.raw.hu (p+(i+t))
    have vi := b.f.raw.hv i
    rw [realAct,realAct,one,v,Int.cast_one,z,mul_one] at r
    rcases uy with u|u <;> rcases vi with f|f <;> rw [u,f] at r <;> push_cast at r <;>
      exfalso <;> linarith only [r,richBefore b x l (by omega),b.f.raw.pos,
        mul_nonneg b.f.raw.pos.le (b.f.raw.hb (2*p))]
  exact read_lt _ (by omega)

theorem payShort (b : Bridge U V U W) (x : Data U V W p q n d i j S)
    (m : 2*p+j=n) (l : p<i) (one : U.coeff i=1) :
    (err p U V*b.f.b.A).coeff (n+p)=b.f.b.A.coeff p+read p d b.f.b.A := by
  have ij := x.ij
  have eq := x.endpt
  have dp := x.pos
  have z (k : ℕ) (h : j<k) (less : k≤p+j) (u : U.coeff k≠0) :
      b.f.b.A.coeff (p+j-k)=0 := by
    rcases b.f.lowBit x.cut.hs (show p+j-k<p by omega) with zero|⟨_,v⟩
    · exact zero
    have hit : V.coeff (p+j)=1 := (x.form _).mpr (by omega)
    exact False.elim (u (b.f.noFull ((b.f.act_hit hit).2.trans_lt
      (by linarith [b.f.raw.pos])) v less))
  have zz : ((U-1-X^i)*b.f.b.A).coeff (p+j)=0 := by
    have low : Low (j+1) (U-1-X^i) := by
      intro k kl
      by_cases t : k=0
      · subst k;simp [b.f.raw.u,show i≠0 by omega,Ne.symm (show i≠0 by omega)]
      have u : U.coeff k=1 ↔ k=i := by
        constructor
        · intro y
          have sm := x.small
          rcases lt_trichotomy k i with v|v|v
          · exact False.elim (sole x.sym x.five b.f.raw.u (by omega) v (by omega) y one)
          · exact v
          exact False.elim (sole x.sym x.five b.f.raw.u (by omega) v (by omega) one y)
        rintro rfl;exact one
      rw [coeff_sub,coeff_sub,coeff_one,if_neg t,coeff_X_pow]
      have := b.f.raw.hu k
      split <;> omega
    apply low.mul_zero
    intro k kl less y
    rw [coeff_sub,coeff_sub,coeff_one,if_neg (show k≠0 by omega),coeff_X_pow,
      if_neg (by omega),sub_zero,sub_zero] at y
    exact z k (by omega) less y
  have alg : err p U V=X^n+X^n*X^d-X^(2*p)*(U-1-X^i) := by
    simp only [err,dev,emit x.form b.f.raw.hv (by omega) ij (by omega),eq,←m,two_mul,pow_add]
    ring
  rw [alg,sub_mul,add_mul,mul_assoc,mul_assoc,coeff_sub,coeff_add,
    mul_comm (X^(2*p)),coeff_mul_X_pow',if_pos (show 2*p≤n+p by omega),
    show n+p-2*p=p+j by omega,zz,sub_zero,Nat.add_comm n p,mul_comm (X^n),
    coeff_mul_X_pow,mul_comm (X^n),coeff_mul_X_pow]
  rfl
end G112
