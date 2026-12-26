import JTouch112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem cap_d (b : Bridge U V U W) (h : PairJ b p q n d c j S m l) (lq : p+l<q) (jp : j<p) (one : read (p+d) q b.f.b.A=1) :
    (gain b.f).coeff (n+d)≤2 := by
  obtain ⟨dp,dc,cj,cp,st,rel,ne,nj,sd,cl,deg,md⟩ := param_j b h
  have hs := h.data.cut.hs
  have lo := h.data.cut.f
  have g := long_pair b h (gain_id b.f) (show 2*d<m by omega) (by omega) (by omega)
  rw [read_at _ (show d≤2*d by omega),show 2*d-d=d by omega,(low_four b h lq).1,
    read_change _ (j:=d) (y:=l) (show 2*d+l=d+(d+l) by omega),miss_d b h lq jp one,
    read_lt _ (show 2*d<S by omega),read_at _ (show 2*d≤2*d by omega),Nat.sub_self,b.f.a0,
    read_lt _ (show 2*d<2*d+l by omega),read_lt _ (show 2*d<d+S by omega),
    read_lt _ (show 2*d<2*d+2*l by omega),show 2*q+2*d=n+d by omega] at g
  have r : 0≤read (n+d) c (gain b.f) := by
    by_cases e : 2*d<c
    · rw [read_low (gain_low b.f h.data.cut.ht) (by omega)]
    rw [read_at _ (by omega),show n+d-c=2*q+(2*d-c) by omega,
      long_first b h (gain_id b.f) (by omega)]
    exact (low_bit b.f hs (by omega)).1
  have k := split_cost b h (show 2*d<2*p by omega) (by omega)
  rw [Side.K,inner_k h.hc b.f.raw.hu _ (by omega)] at k
  have y := (small_mark b.f hs (show 2*d<c+p by omega)).1
  omega

theorem tight_s (b : Bridge U V U W) (h : PairJ b p q n d c j S m l) (lq : p+l<q) (jp : j<p) (one : read (p+d) q b.f.b.A=1) :
    b.f.K.coeff S+read S p b.f.K≤1 := by
  obtain ⟨dp,dc,cj,cp,st,rel,ne,nj,sd,cl,deg,md⟩ := param_j b h
  have t := kshort b h (show S<2*j by omega) (by omega) (by omega)
  rw [read_at _ (show j≤S by omega),show S-j=d by omega,(low_four b h lq).1,
    read_at _ le_rfl,Nat.sub_self,b.f.a0,show 2*p+S=n+d by omega] at t
  have y := (enough_pay (t:=n+d) b.f).2.2
  have g := cap_d b h lq jp one
  omega
end G112Audit
#check G112Audit.cap_d
#print axioms G112Audit.cap_d
#check G112Audit.tight_s
#print axioms G112Audit.tight_s
