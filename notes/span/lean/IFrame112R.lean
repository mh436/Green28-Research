import JEnd112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

structure PairI (b : Bridge U V U W) (p q n d i j S c m l r : ℕ) : Prop where
  data : Data U V W p q n d i j S
  hc : Heavy U c m
  early : 2*i≤c
  cp : c<p
  ni : n=2*p+i
  jl : j=i+l
  qr : q=p+r
  short : U.natDegree<4*q+5

theorem param_i (b : Bridge U V U W) (h : PairI b p q n d i j S c m l r) :
    0<d ∧ 0<r ∧ i<j ∧ 0<l ∧ q=p+r ∧ i=d+2*r ∧ j=i+l ∧
    2*m=p+q+S ∧ p<q ∧ 2*i≤c ∧ c<p ∧ S=j+d ∧ n=2*q+d ∧ n=2*p+i ∧ U.natDegree=2*m := by
  have ij := h.data.ij
  have cl := h.jl
  have st := h.data.cut.st
  have qp := h.qr
  have ne := h.data.at_n
  have nj := h.ni
  have deg := h.hc.2.2.1
  exact ⟨h.data.pos,by omega,ij,by omega,qp,by omega,cl,deg.symm.trans h.data.span,st,
    h.early,h.cp,h.data.endpt,ne,nj,deg⟩

theorem lite_i (b : Bridge U V U W) (h : PairI b p q n d i j S c m l r) :
    V.coeff p=1 ∧ V.coeff (p+i)=1 ∧ V.coeff (p+j)=1 ∧ V.coeff (p+S)=1 ∧
    W.coeff q=1 ∧ W.coeff (q+d)=1 ∧ W.coeff (q+(d+l))=1 ∧ W.coeff (q+S)=1 := by
  obtain ⟨dp,ri,ij,ir,qp,ii,cl,md,st,c2,cp,sd,ne,nj,deg⟩ := param_i b h
  refine ⟨?_,?_,?_,?_,?_,?_,?_,?_⟩ <;>
    first | apply (h.data.form _).mpr;omega | apply (h.data.back b _).mpr;omega

theorem from_void (b : Bridge U V U W) (hs : First p V)
    (w : W.coeff k=1) (v : V.coeff i=1) (tp : t<p)
    (eq : i+t=k) (early : k<3*p) : b.f.b.A.coeff t=0 := by
  apply low_bank_zero b.f hs tp
  intro z
  have x := open_cell b.f v (show 0<b.f.B.coeff t by rw [z];norm_num)
  have y := void_under b hs w b.f.raw.b (by omega)
  rw [Nat.add_zero,←eq,x] at y
  omega

theorem boost_void (b : Bridge U V U W) (hs : First p V)
    (w : W.coeff k=1) (v : V.coeff i=1) (tp : t<p)
    (eq : k+t=i) (early : i<3*p) : b.f.b.A.coeff t=0 := by
  apply low_bank_zero b.f hs tp
  intro z
  have y := void_under b hs w z (by omega)
  rw [eq,(b.f.act_hit v).1] at y
  omega
end G112Audit
#check G112Audit.param_i
#print axioms G112Audit.param_i
#check G112Audit.lite_i
#print axioms G112Audit.lite_i
#check G112Audit.from_void
#print axioms G112Audit.from_void
#check G112Audit.boost_void
#print axioms G112Audit.boost_void
