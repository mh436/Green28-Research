import JRho112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem j_error (b : Bridge U V U W) (h : PairJ b p q n d c j S m l) (A : ZP) (bd : t<2*m-c) :
    (err p U V*A).coeff (2*p+t)=read t j A+read t S A-read t m A := by
  obtain ⟨dp,dc,cj,cp,st,rel,ne,nj,sd,cl,deg,md⟩ := param_j b h
  have eq : err p U V=X^(2*p)*(X^j+X^S-X^m-X^(2*m-c)-X^(2*m)) := by
    rw [err,dev,emit h.data.form b.f.raw.hv (by omega) cj (by omega),
      heavy_emit h.hc b.f.raw.hu,two_mul]
    simp only [pow_add]
    ring
  rw [eq,mul_assoc,mul_comm (X^(2*p)),Nat.add_comm (2*p),coeff_mul_X_pow]
  simp only [add_mul,sub_mul,coeff_add,coeff_sub,
    show ∀ (k : ℕ) (P : ZP) (m : ℕ), (X^k*P).coeff m=read m k P from fun _ _ _ => rfl]
  rw [read_lt _ bd,read_lt _ (show t<2*m by omega)]
  omega

theorem short_read (b : Bridge U V U W) (h : PairJ b p q n d c j S m l) (row : Y*U^2=norm U V*A)
    (small : t<2*j) (bd : t<p+j) (tm : t<m) :
    (Y-(U*A)).coeff (2*p+t)=(U*A).coeff t+read t p (U*A)+
      2*(read t j A + read t S A) := by
  obtain ⟨dp,dc,cj,cp,st,rel,ne,nj,sd,cl,deg,md⟩ := param_j b h
  have ap := approx (n:=2*p+t) row b.f.raw.u (lows h.data.cut.f) (same U (n+2*p+t))
    h.data.cut.hs.low (by omega) (by omega) (by omega) (by omega)
  have eq := ap (2*p+t) (by omega)
  have x : Y.coeff (2*p+t)=(U*A).coeff (2*p+t)+read (2*p+t) (2*p) (U*A)+
      read (2*p+t) (3*p) (U*A)+2*(err p U V*A).coeff (2*p+t)+
      3*read (2*p+t) p (err p U V*A) := by
    simpa only [coeff_sub,sub_eq_zero,ans,coeff_add,coeff_C_mul,G105.read,
      sub_self,zero_mul,coeff_zero,mul_zero,add_zero] using eq
  rw [read_at _ (show 2*p≤2*p+t by omega),Nat.add_sub_cancel_left,
    read_change _ (j:=t) (y:=p) (show (2*p+t)+p=t+3*p by omega),
    read_low (k:=p) (h.data.cut.f.right _) (show 2*p+t<n+p by omega),
    j_error b h _ (by omega),read_lt _ tm] at x
  rw [coeff_sub]
  omega

theorem kshort (b : Bridge U V U W) (h : PairJ b p q n d c j S m l) (small : t<2*j) (bd : t<p+j) (tm : t<m) :
    (eqpay b.f).coeff (2*p+t)=b.f.K.coeff t+read t p b.f.K+
      2*(read t j b.f.b.A + read t S b.f.b.A) :=
  short_read b h b.f.b.aa.symm small bd tm

theorem low_bank_zero (f : Side U V U W) (hs : First p V)
    (early : t<p) (nb : f.B.coeff t≠1) : f.b.A.coeff t=0 :=
  (f.lowBit hs early).resolve_right (fun u => nb u.2)

theorem low_bank_one (f : Side U V U W) (hs : First p V)
    (early : t<p) (nb : f.B.coeff t=1) : f.b.A.coeff t=1 := by
  have := (f.below hs early).2.trans nb
  exact_mod_cast this

theorem low_bit (f : Side U V U W) (hs : First p V)
    (early : t<p) : 0≤f.b.A.coeff t ∧ f.b.A.coeff t≤1 := by
  have := f.lowBit hs early
  omega
end G112Audit
#check G112Audit.j_error
#print axioms G112Audit.j_error
#check G112Audit.short_read
#print axioms G112Audit.short_read
#check G112Audit.kshort
#print axioms G112Audit.kshort
#check G112Audit.low_bank_zero
#print axioms G112Audit.low_bank_zero
#check G112Audit.low_bank_one
#print axioms G112Audit.low_bank_one
#check G112Audit.low_bit
#print axioms G112Audit.low_bit
