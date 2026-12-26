import HSquare112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem h_width (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (mg : q+d<2*c) (yj : j=p+x+y) :
    0<y ∧ y≤r ∧ y<l ∧ d+y<p ∧ d+y<c ∧
    2*d+y<m ∧ 2*d+y<2*c ∧ 2*d+y<p+c ∧
    p+2*m=3*q+(2*d+y) ∧ (c≤2*r → 2*d+y<c) := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  obtain ⟨ce,jq,jc,xr,xc,lp,lc,le,em,jm,pc,orq⟩ := h_band b h mg
  have w := h_disjoint b h mg
  refine ⟨by omega,by omega,by omega,by omega,by omega,by omega,
    by omega,by omega,by omega,?_⟩
  intro tc
  rcases w with u|u <;> omega

theorem h_frac (hc : Heavy U c m) (hu : Bits U) (A : ZP) (lt : t<c+k) :
    read t k ((2-U)*A)=read t k A := by
  rw [show (2-U)*A=A-(U-1)*A by ring, G105.read,mul_sub,coeff_sub,
    (lowX k |>.prod ((heavy_quiet hc hu).right A)) t (by omega),sub_zero]
  rfl

theorem h_wide_num (hc : Heavy U c m) (hu : Bits U) (A : ZP) (lt : t<m) :
    ((2-U)*A).coeff t=A.coeff t-read t c A := by
  rw [show (2-U)*A=A+A-U*A by ring,coeff_sub,coeff_add,inner_k hc hu A lt]
  omega
end G112Audit
#check G112Audit.h_width
#print axioms G112Audit.h_width
#check G112Audit.h_frac
#print axioms G112Audit.h_frac
#check G112Audit.h_wide_num
#print axioms G112Audit.h_wide_num
