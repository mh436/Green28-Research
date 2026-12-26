import SCommon112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem s_error (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z) (A : ZP) (bd : t<2*m-c) :
    (err p U V*A).coeff (2*p+t)=read t i A+read t j A+read t S A-read t c A-read t m A := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  have eq : err p U V=X^(2*p)*(X^i+X^j+X^S-X^c-X^m-X^(2*m-c)-X^(2*m)) := by
    rw [err,dev,emit h.data.form b.f.raw.hv (by omega) (by omega) (by omega),
      heavy_emit h.hc b.f.raw.hu,two_mul]
    simp only [pow_add]
    ring
  rw [eq,mul_assoc,mul_comm (X^(2*p)),Nat.add_comm (2*p),coeff_mul_X_pow]
  simp only [add_mul,sub_mul,coeff_add,coeff_sub,
    show ∀ (k : ℕ) (P : ZP) (m : ℕ), (X^k*P).coeff m=read m k P from fun _ _ _ => rfl]
  rw [read_lt _ bd,read_lt _ (show t<2*m by omega)]
  omega



theorem s_short (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z) (pt : p≤t) (tm : t<m) (ti : t<p+i) :
    (eqpay b.f).coeff (2*p+t)=b.f.K.coeff t+b.f.K.coeff (t-p)+
      2*(read t i b.f.b.A+read t j b.f.b.A+read t S b.f.b.A-read t c b.f.b.A) := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  have lo1 := s_low b h
  have row := b.f.frow hs lo1 (show 2*p+t<p+i+(p+i) by omega) (by omega)
  have low : Low (2*p+i) (err p U V) := by
    rw [err,show 2*p+i=p+(p+i) by omega]
    exact (lowX p).prod lo1
  rw [read_low (k:=p) (low.right _) (show 2*p+t<2*p+i+p by omega),
    read_at _ (show 2*p≤2*p+t by omega),Nat.add_sub_cancel_left,
    read_at _ (show 3*p≤2*p+t by omega),show 2*p+t-3*p=t-p by omega,
    s_error b h b.f.b.A (show t<2*m-c by omega),read_lt _ tm] at row
  rw [eqpay,coeff_sub]
  omega

theorem s_other (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z) (pt : p≤t) (tm : t<m) (ti : t<p+i) :
    (gain b.h).coeff (2*p+t)=b.h.K.coeff t+b.h.K.coeff (t-p)+
      2*(read t i b.h.b.A+read t j b.h.b.A+read t S b.h.b.A-read t c b.h.b.A) := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  have lo1 := s_low b h
  have row := b.h.hrow hs lo1 (same U (n+q+t))
    (by omega) (show 2*p+t<p+i+(p+i) by omega) (by omega) (by omega)
  have low : Low (2*p+i) (err p U V) := by
    rw [err,show 2*p+i=p+(p+i) by omega]
    exact (lowX p).prod lo1
  rw [sub_self,zero_mul,coeff_zero,
    read_low (k:=p) (low.right _) (show 2*p+t<2*p+i+p by omega),
    read_at _ (show 2*p≤2*p+t by omega),Nat.add_sub_cancel_left,
    read_at _ (show 3*p≤2*p+t by omega),show 2*p+t-3*p=t-p by omega,
    s_error b h b.h.b.A (show t<2*m-c by omega),read_lt _ tm] at row
  rw [gain,coeff_sub]
  omega
end G112Audit
#check G112Audit.s_error
#print axioms G112Audit.s_error
#check G112Audit.s_short
#print axioms G112Audit.s_short
#check G112Audit.s_other
#print axioms G112Audit.s_other
