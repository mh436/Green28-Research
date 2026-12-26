import IEnd112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

structure MatchD (b : Bridge U V U W) (p q n d c j S m l r x : ℕ) : Prop where
  data : Data U V W p q n d c j S
  hc : Heavy U c m
  alpha : (err p U V).coeff n=0
  short : U.natDegree<4*q+5
  jl : j=c+l
  qr : q=p+r
  nx : n=3*p+x

theorem param_d (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) :
    0<d ∧ d<c ∧ c<j ∧ c<q ∧ 0<r ∧ q=p+r ∧ 2*r≤p ∧
    p+x=d+2*r ∧ x≤d ∧ x<q ∧ p+x<j ∧ j=c+l ∧ S=j+d ∧
    n=2*q+d ∧ n=3*p+x ∧ 2*m=p+q+S ∧ U.natDegree=2*m := by
  have d0 := h.data.pos
  have d1 := h.data.di
  have d2 := h.data.ij
  have d3 := inside_long b h.data h.alpha h.short h.hc
  have d4 := h.data.cut.st
  have d5 := h.data.rel
  have d6 := h.qr
  have d7 := h.nx
  have d8 := h.data.at_n
  have d9 := h.data.endpt
  have da := h.data.span
  have db := h.hc.2.2.1
  have dc := strict_j b h.data h.alpha
  have dd := h.jl
  have t := h.data.small
  have g := h.data.cut.five
  constructor
  · omega
  refine ⟨d1,d2,d3,by omega,d6,by omega,by omega,by omega,by omega,by omega,dd,
    d9,d8,d7,by omega,db⟩

theorem lite_d (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) :
    V.coeff p=1 ∧ V.coeff (p+c)=1 ∧ V.coeff (p+j)=1 ∧ V.coeff (p+S)=1 ∧
    W.coeff q=1 ∧ W.coeff (q+d)=1 ∧ W.coeff (q+(d+l))=1 ∧ W.coeff (q+S)=1 := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  refine ⟨?_,?_,?_,?_,?_,?_,?_,?_⟩ <;>
    first | apply (h.data.form _).mpr;omega | apply (h.data.back b _).mpr;omega
end G112Audit
#check G112Audit.param_d
#print axioms G112Audit.param_d
#check G112Audit.lite_d
#print axioms G112Audit.lite_d
