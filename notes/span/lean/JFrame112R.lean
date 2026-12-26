import LateEnd112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

structure PairJ (b : Bridge U V U W) (p q n d c j S m l : ℕ) : Prop where
  data : Data U V W p q n d c j S
  hc : Heavy U c m
  cp : c<p
  nj : n=2*p+j
  cl : j=c+l
  alpha : (err p U V).coeff n=1
  short : U.natDegree<4*q+5

theorem param_j (b : Bridge U V U W) (h : PairJ b p q n d c j S m l) :
    0<d ∧ d<c ∧ c<j ∧ c<p ∧ p<q ∧ 2*q≤3*p ∧ n=2*q+d ∧ n=2*p+j ∧
      S=j+d ∧ j=c+l ∧ U.natDegree=2*m ∧ 2*m=p+q+S := by
  exact ⟨h.data.pos,h.data.di,h.data.ij,h.cp,h.data.cut.st,h.data.rel,h.data.at_n,h.nj,
    h.data.endpt,h.cl,h.hc.2.2.1,h.hc.2.2.1.symm.trans h.data.span⟩

theorem heavy_emit (hc : Heavy U c m) (hu : Bits U) :
    U = 1+X^c+X^m+X^(2*m-c)+X^(2*m) := by
  ext t
  obtain ⟨pos,cm,_,hit⟩ := hc
  have := hu t
  have := hit t
  simp only [coeff_add,coeff_one,coeff_X_pow]
  split_ifs <;> omega

theorem heavy_quiet (hc : Heavy U c m) (hu : Bits U) : Low c (U-1) := by
  intro t lt
  obtain ⟨pos,cm,_,hit⟩ := hc
  rw [coeff_sub,coeff_one]
  have := hit t
  have := hu t
  split <;> omega

theorem inner_gap (hc : Heavy U c m) (hu : Bits U) : Low m (U-1-X^c) := by
  intro t lt
  obtain ⟨pos,cm,_,hit⟩ := hc
  rw [coeff_sub,coeff_sub,coeff_X_pow,coeff_one]
  have := hit t
  have := hu t
  split_ifs <;> omega

theorem inner_k (hc : Heavy U c m) (hu : Bits U) (A : ZP) (tm : t<m) :
    (U*A).coeff t=A.coeff t+read t c A := by
  have a := (inner_gap hc hu).right A t tm
  rw [sub_mul,sub_mul,one_mul,coeff_sub,coeff_sub] at a
  unfold G105.read
  omega

theorem shift_inner (hc : Heavy U c m) (hu : Bits U) (A : ZP) (z : Low k A)
    (tm : t<k+m) : (U*A).coeff t=A.coeff t+read t c A := by
  have a := ((inner_gap hc hu).prod z) t (by omega)
  rw [sub_mul,sub_mul,one_mul,coeff_sub,coeff_sub] at a
  unfold G105.read
  omega

theorem read_change (A : ZP) (eq : i+y=j+x) : read i x A = read j y A := by
  by_cases l : x≤i
  · rw [read_at _ l,read_at _ (by omega),show i-x=j-y by omega]
  rw [read_lt _ (by omega),read_lt _ (by omega)]

theorem light_zeros (b : Bridge U V U W) (h : PairJ b p q n d c j S m l) :
    V.coeff p=1 ∧ V.coeff (p+c)=1 ∧ V.coeff (p+j)=1 ∧ V.coeff (p+S)=1 ∧
    W.coeff q=1 ∧ W.coeff (q+d)=1 ∧ W.coeff (q+(d+l))=1 ∧ W.coeff (q+S)=1 := by
  obtain ⟨dp,dc,cj,cp,st,rel,ne,nj,sd,cl,deg,md⟩ := param_j b h
  refine ⟨?_,?_,?_,?_,?_,?_,?_,?_⟩ <;>
    first | apply (h.data.form _).mpr;omega | apply (h.data.back b _).mpr;omega
end G112Audit
#check G112Audit.param_j
#print axioms G112Audit.param_j
#check G112Audit.heavy_emit
#print axioms G112Audit.heavy_emit
#check G112Audit.heavy_quiet
#print axioms G112Audit.heavy_quiet
#check G112Audit.inner_gap
#print axioms G112Audit.inner_gap
#check G112Audit.inner_k
#print axioms G112Audit.inner_k
#check G112Audit.shift_inner
#print axioms G112Audit.shift_inner
#check G112Audit.read_change
#print axioms G112Audit.read_change
#check G112Audit.light_zeros
#print axioms G112Audit.light_zeros
