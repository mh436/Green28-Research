import JEqual112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem from_debt (b : Bridge U V U W) (h : PairJ b p q n d c j S m l) (lq : p+l<q) (pj : p≤j+l) (ex : ExactJ b p q n d c l) :
    ∃ u, u+c=p-c+d ∧ 0<(gain b.f).coeff (2*q+u) := by
  obtain ⟨dp,dc,cj,cp,st,rel,ne,nj,sd,cl,deg,md⟩ := param_j b h
  have hs := h.data.cut.hs
  have lo := h.data.cut.f
  let v := p-c+d
  have vv : v=p-c+d := rfl
  have lt : v<p := by omega
  have z := long_pair b h (gain_id b.f) (show v<m by omega) (by omega) (by omega)
  have i := ex.neg
  rw [show n+p-c=2*q+v by omega] at i
  have a := (low_bit b.f hs lt).1
  have j1 := (small_mark b.f hs (show v<d+p by omega)).1
  have j2 := (small_mark b.f hs (show v<d+l+p by omega)).1
  have j3 := (small_mark b.f hs (show v<S+p by omega)).1
  have j4 := (small_mark b.f hs (show v<2*d+p by omega)).1
  have j5 := (small_mark b.f hs (show v<2*d+l+p by omega)).1
  have j6 := (small_mark b.f hs (show v<d+S+p by omega)).1
  have j7 := (small_mark b.f hs (show v<2*d+2*l+p by omega)).1
  have j8 := (small_mark b.f hs (show v<q+p by omega)).1
  have pos : 0<read (2*q+v) c (gain b.f) := by omega
  have le : c≤v := by
    by_contra! bad
    rw [read_low (gain_low b.f h.data.cut.ht) (by omega)] at pos
    omega
  rw [read_at _ (by omega),show 2*q+v-c=2*q+(v-c) by omega] at pos
  exact ⟨v-c,by omega,pos⟩

theorem first_donor (b : Bridge U V U W) (h : PairJ b p q n d c j S m l) (lq : p+l<q) (pj : p≤j+l) (ex : ExactJ b p q n d c l) :
    j<p ∧ ∃ y, (y=0 ∨ y=d) ∧
      (read (p-c+l+y) j b.f.b.A=1 ∨ read (p-c+l+y) S b.f.b.A=1) := by
  obtain ⟨dp,dc,cj,cp,st,rel,ne,nj,sd,cl,deg,md⟩ := param_j b h
  have hs := h.data.cut.hs
  have lo := h.data.cut.f
  obtain ⟨u,ue,up⟩ := from_debt b h lq pj ex
  have ul : u<l := by omega
  have z := long_pair b h (gain_id b.f) (show u<m by omega) (by omega) (by omega)
  rw [read_low (gain_low b.f h.data.cut.ht) (show 2*q+u<2*q+c by omega),
    read_lt _ (show u<d+l by omega),read_lt _ (show u<S by omega),
    read_lt _ (show u<2*d+l by omega),read_lt _ (show u<d+S by omega),
    read_lt _ (show u<2*d+2*l by omega),read_lt _ (show u<q by omega)] at z
  have a := low_bit b.f hs (show u<p by omega)
  have x := small_mark b.f hs (show u<d+p by omega)
  have y := small_mark b.f hs (show u<2*d+p by omega)
  refine ⟨by omega,?_⟩
  by_cases one : b.f.b.A.coeff u=1
  · refine ⟨d,.inr rfl,.inl ?_⟩
    rwa [read_at _ (by omega),show p-c+l+d-j=u by omega]
  refine ⟨0,.inl rfl,?_⟩
  rw [read_change _ (j:=u) (y:=d) (show p-c+l+0+d=u+j by omega),
    read_change _ (j:=u) (y:=2*d) (show p-c+l+0+2*d=u+S by omega)]
  omega
end G112Audit
#check G112Audit.from_debt
#print axioms G112Audit.from_debt
#check G112Audit.first_donor
#print axioms G112Audit.first_donor
