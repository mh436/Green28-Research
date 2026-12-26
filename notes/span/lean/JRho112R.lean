import JGain112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem read_low (lo : Low i A) (early : t<i+k) : read t k A=0 := by
  by_cases p : k≤t
  · rw [read_at _ p,lo _ (by omega)]
  exact read_lt _ (by omega)

theorem rho_square (S d l : ℕ) (wd : d+l<S) (A : ZP) (tt : t<d+l+S) :
    let R := 1+X^d+X^(d+l)+(X^S:ZP)
    (R^2*A).coeff t=A.coeff t+2*read t d A+2*read t (d+l) A+2*read t S A+
      read t (2*d) A+2*read t (2*d+l) A+2*read t (d+S) A+read t (2*d+2*l) A := by
  intro R
  have e : R^2=1+X^d+X^d+X^(d+l)+X^(d+l)+X^S+X^S+X^(2*d)+X^(2*d+l)+X^(2*d+l)+
      X^(d+S)+X^(d+S)+X^(2*d+2*l)+X^(d+l+S)+X^(d+l+S)+X^(S+S) := by
    dsimp only [R]
    simp only [two_mul,pow_add]
    ring
  rw [e]
  simp only [add_mul,one_mul,coeff_add,
    show ∀ (k : ℕ) (P : ZP) (m : ℕ), (X^k*P).coeff m=read m k P from fun _ _ _ => rfl]
  rw [read_lt _ tt,read_lt _ (show t<S+S by omega)]
  omega

theorem long_pair (b : Bridge U V U W) (h : PairJ b p q n d c j S m l)
    (eq : U^2*Y=W^2*(U*A)+W^3*A) (tm : t<m) (tq : t<q+d) (tt : t<d+l+S) :
    Y.coeff (2*q+t)+ read (2*q+t) c Y =
      A.coeff t+2*read t d A+2*read t (d+l) A+2*read t S A+
      read t (2*d) A+2*read t (2*d+l) A+2*read t (d+S) A+read t (2*d+2*l) A+read t q A := by
  obtain ⟨dp,dc,cj,cp,st,rel,ne,nj,sd,cl,deg,md⟩ := param_j b h
  let R := 1+X^d+X^(d+l)+(X^S:ZP)
  have h1 : Low d (U-1) := (heavy_quiet h.hc b.f.raw.hu).mono dc.le
  have h2 : Low d (R-1) := by
    rw [show R-1=X^d+X^(d+l)+(X^S:ZP) by dsimp only [R];ring]
    exact ((lowX _).plus ((lowX _).mono (by omega))).plus ((lowX _).mono (by omega))
  have w : W=X^q*R := by
    rw [emit (h.data.back b) b.h.raw.hv dp (by omega) (by omega),
      show S-c=d+l by omega]
    dsimp only [R]
    simp only [pow_add]
    ring
  have gain_low' := gap_pay eq b.f.raw.u h.data.cut.ht.low
  have z := times_u eq b.f.raw.u w h1 h2 tq
  rw [shift_inner h.hc b.f.raw.hu _ gain_low' (by omega)] at z
  exact z.trans (congrArg (· + read t q A) (rho_square S d l (by omega) A tt))

theorem long_first (b : Bridge U V U W) (h : PairJ b p q n d c j S m l) (eq : U^2*Y=W^2*(U*A)+W^3*A)
    (early : t<d) : Y.coeff (2*q+t)=A.coeff t := by
  obtain ⟨dp,dc,cj,cp,st,rel,ne,nj,sd,cl,deg,md⟩ := param_j b h
  have z := long_pair b h eq (show t<m by omega) (by omega) (by omega)
  rw [read_low (k:=c) (gap_pay eq b.f.raw.u h.data.cut.ht.low) (show 2*q+t<2*q+c by omega),
    read_lt _ early,read_lt _ (show t<d+l by omega),read_lt _ (show t<S by omega),
    read_lt _ (show t<2*d by omega),read_lt _ (show t<2*d+l by omega),
    read_lt _ (show t<d+S by omega),read_lt _ (show t<2*d+2*l by omega),
    read_lt _ (show t<q by omega)] at z
  omega
end G112Audit
#check G112Audit.read_low
#print axioms G112Audit.read_low
#check G112Audit.rho_square
#print axioms G112Audit.rho_square
#check G112Audit.long_pair
#print axioms G112Audit.long_pair
#check G112Audit.long_first
#print axioms G112Audit.long_first
