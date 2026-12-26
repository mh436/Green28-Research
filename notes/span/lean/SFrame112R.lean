import NEnd112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

structure Strict (b : Bridge U V U W) (p q n d i j S c m l r x y z : ℕ) : Prop where
  data : Data U V W p q n d i j S
  hc : Heavy U c m
  alpha : (err p U V).coeff n=0
  short : U.natDegree<4*q+5
  qr : q=p+r
  nx : n=3*p+x
  ix : i=p+x+y
  ci : c=i+z
  jl : j=i+l
  yp : 0<y
  zp : 0<z
  cd : c≤p+d

theorem param_s (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z) :
    0<d ∧ 0<l ∧ i<c ∧ c<q ∧ 0<r ∧ 0<y ∧ 0<z ∧ q=p+r ∧ 2*r≤p ∧
    p+x=d+2*r ∧ i=p+x+y ∧ c=i+z ∧ j=i+l ∧ x+y+z≤d ∧ S=j+d ∧
    n=2*q+d ∧ n=3*p+x ∧ 2*m=p+q+S ∧ U.natDegree=2*m ∧ 2*m≤4*q+4 := by
  have st := h.data.cut.st
  have rel := h.data.rel
  have ne := h.data.at_n
  have deg := h.hc.2.2.1
  have sp := h.data.span
  have sh := h.short
  have cq := inside_long b h.data h.alpha h.short h.hc
  have qr := h.qr
  have nx := h.nx
  have ix := h.ix
  have ci := h.ci
  have cd := h.cd
  have zp := h.zp
  have ij := h.data.ij
  have jl := h.jl
  exact ⟨h.data.pos,by omega,by omega,cq,by omega,h.yp,zp,qr,by omega,by omega,ix,ci,h.jl,
    by omega,h.data.endpt,ne,nx,by omega,deg,by omega⟩

theorem lite_s (b : Bridge U V U W) (h : Strict b p q n d i j S c m l r x y z) :
    V.coeff p=1 ∧ V.coeff (p+i)=1 ∧ V.coeff (p+j)=1 ∧ V.coeff (p+S)=1 ∧
    W.coeff q=1 ∧ W.coeff (q+d)=1 ∧ W.coeff (q+(d+l))=1 ∧ W.coeff (q+S)=1 := by
  obtain ⟨dp,lp,ic,cq,ri,yp,zp,qp,rp,xe,ix,ci,cl,hd,sd,ne,nx,md,deg,sh⟩ := param_s b h
  have ij := h.data.ij
  refine ⟨?_,?_,?_,?_,?_,?_,?_,?_⟩ <;>
    first | apply (h.data.form _).mpr;omega | apply (h.data.back b _).mpr;omega
end G112Audit
#check G112Audit.param_s
#print axioms G112Audit.param_s
#check G112Audit.lite_s
#print axioms G112Audit.lite_s
