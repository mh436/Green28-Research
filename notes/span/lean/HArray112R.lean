import HFlow112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem h_array (form : Four V p c j S) (hv : Bits V) (cp : 0<c) (cj : c<j) (js : j<S) (A : ZP) (t : ℕ) :
    (V^2*A).coeff (2*p+t) =
    A.coeff t+2*read t c A+2*read t j A+2*read t S A+read t (c+c) A+
      2*read t (c+j) A+2*read t (c+S) A+read t (j+j) A+2*read t (j+S) A+read t (S+S) A := by
  have eq : V^2=X^(2*p)*(1+X^c+X^c+X^j+X^j+X^S+X^S+X^(c+c)+X^(c+j)+X^(c+j)+
      X^(c+S)+X^(c+S)+X^(j+j)+X^(j+S)+X^(j+S)+X^(S+S)) := by
    rw [emit form hv cp cj js]
    simp only [two_mul,pow_add]
    ring
  rw [eq,mul_assoc,mul_comm (X^(2*p)),Nat.add_comm (2*p) t,coeff_mul_X_pow]
  simp only [add_mul,one_mul,coeff_add,
    show ∀ (k : ℕ) (P : ZP) (m : ℕ), (X^k*P).coeff m=read m k P from fun _ _ _ => rfl]
  omega

theorem h_edge (b : Bridge U V U W) (wk : W.coeff k=1) (ui : U.coeff i=1)
    (e : t+i=k+y) : read t y (b.f.b.A+b.f.b.P)=0 := by
  rw [read_change _ e,h_null b wk ui]

theorem h_table (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) :
    (U*(b.f.F-b.f.K)).coeff (p+2*m)=
      read (q+d) j b.f.b.A+2*read q j b.f.b.A+read q S b.f.b.A := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨vp,vc,vj,vs,wq,wd,wl,ws⟩ := lite_d b h
  let A := b.f.b.A+b.f.b.P
  have w := h_null b ws b.f.raw.u
  rw [read_at _ (Nat.zero_le _),Nat.sub_zero] at w
  have uc := (h.hc.2.2.2 c).mpr (by omega)
  have z1 := h_edge b wl b.f.raw.u (show q+S+0=q+(d+l)+c by omega)
  have z2 := h_edge b wd b.f.raw.u (show q+S+0=q+d+j by omega)
  have z3 := h_edge b wq b.f.raw.u (show q+S+0=q+S by omega)
  have z4 := h_edge b wl uc (show q+S+c=q+(d+l)+(c+c) by omega)
  have z5 := h_edge b wd uc (show q+S+c=q+d+(c+j) by omega)
  have z6 := h_edge b wq uc (show q+S+c=q+(c+S) by omega)
  rw [h_true,show p+2*m=2*p+(q+S) by omega,h_array h.data.form b.f.raw.hv (by omega) cj (by omega),
    w,z1,z2,z3,z4,z5,z6,read_change A (show q+S+j=(q+d)+(j+j) by omega),
    read_change A (show q+S+j=q+(j+S) by omega),read_change A (show q+S+S=q+(S+S) by omega)]
  dsimp only [A]
  rw [h_nat b.f hs (show q+d<j+p by omega),
    h_nat b.f hs (show q<j+p by omega),h_nat b.f hs (show q<S+p by omega)]
  ring
end G112Audit
#check G112Audit.h_array
#print axioms G112Audit.h_array
#check G112Audit.h_edge
#print axioms G112Audit.h_edge
#check G112Audit.h_table
#print axioms G112Audit.h_table
