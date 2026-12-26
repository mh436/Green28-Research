import JThird112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem pdef (f : Side U V U W) :
    U*(f.b.P-X^p*f.b.A)=dev p U V*f.b.A := by
  rw [dev]
  apply mul_left_cancel₀ (nz0 (n0 0 1 (-1) f.raw.u f.raw.v))
  linear_combination U*f.b.pp - V*f.b.aa

theorem p_level (b : Bridge U V U W) (h : PairJ b p q n d c j S m l) (tp : t<p) (tc : t<j+c) :
    b.f.b.P.coeff (p+t)=b.f.b.A.coeff t+
      (read t j b.f.b.A+read t S b.f.b.A) := by
  obtain ⟨dp,dc,cj,cp,st,rel,ne,nj,sd,cl,deg,md⟩ := param_j b h
  let R := b.f.b.P-X^p*b.f.b.A
  have z : Low (p+j) R := by
    apply Low.strip _ b.f.raw.u
    dsimp only [R]
    rw [mul_comm _ U,pdef]
    exact ((lows h.data.cut.f).mono (by omega)).right _
  have roll := ((heavy_quiet h.hc b.f.raw.hu).prod z) (p+t) (by omega)
  rw [sub_mul,one_mul,coeff_sub,sub_eq_zero] at roll
  have g := j_error b h b.f.b.A (show t<2*m-c by omega)
  rw [read_lt _ (show t<m by omega),sub_zero,err,mul_assoc,mul_comm (X^p),
    show 2*p+t=(p+t)+p by omega,coeff_mul_X_pow,←pdef] at g
  change (U*R).coeff (p+t)=_ at g
  rw [roll] at g
  dsimp only [R] at g
  rw [coeff_sub,mul_comm (X^p),Nat.add_comm p t,coeff_mul_X_pow] at g
  rw [Nat.add_comm p t]
  omega

theorem value_p (f : Side U V U W) (hs : First p V)
    (tp : t<2*p) : (f.b.P.coeff t=0 → f.B.coeff t=0 ∨ f.B.coeff t=1) ∧
      (f.b.P.coeff t=1 → f.B.coeff t=1-f.a) := by
  have z := f.b.entry t
  have low := (table_order f.b f.raw.u f.raw.v f.head hs.at_s hs.low).2.2.1
  rw [low t (by omega),Int.cast_zero,mul_zero,add_zero,zero_sub] at z
  have nn := f.raw.hb t
  have hi := f.raw.bound t
  constructor
  · intro e
    rw [e,Int.cast_zero,mul_zero,add_zero] at z
    rw [z] at nn hi ⊢
    norm_cast at *
    omega
  intro e
  rw [e,Int.cast_one,mul_one] at z
  have pos : (0:ℝ)<f.b.A.coeff t := by linarith only [z,nn,f.raw.pos]
  have lt : (f.b.A.coeff t:ℝ)<2 := by linarith only [z,hi,f.raw.lt]
  have i0 : 0<f.b.A.coeff t := by exact_mod_cast pos
  have i1 : f.b.A.coeff t<2 := by exact_mod_cast lt
  rw [show f.b.A.coeff t=1 by omega,Int.cast_one] at z
  linarith only [z]

theorem low_natural (b : Bridge U V U W) (h : PairJ b p q n d c j S m l) (tj : t<j) (tp : t<p) (z : b.f.b.A.coeff t=0) :
    b.f.B.coeff (p+t)=0 ∨ b.f.B.coeff (p+t)=1 := by
  obtain ⟨dp,dc,cj,cp,st,rel,ne,nj,sd,cl,deg,md⟩ := param_j b h
  apply (value_p b.f h.data.cut.hs (show p+t<2*p by omega)).1
  rw [p_level b h tp (by omega),read_lt _ tj,read_lt _ (show t<S by omega),z];ring
end G112Audit
#check G112Audit.pdef
#print axioms G112Audit.pdef
#check G112Audit.p_level
#print axioms G112Audit.p_level
#check G112Audit.value_p
#print axioms G112Audit.value_p
#check G112Audit.low_natural
#print axioms G112Audit.low_natural
