import NTally112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem n_coupon (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (jq : q<j) (bad : q<c+d) :
    (eqpay b.h).coeff (n+q-c) + (eqpay b.h).coeff (n+q-2*c)=0 := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  obtain ⟨z,v⟩ := d_long_void b h
  have a := d_pair b h (charge_eq b.h) (show q+d-c<m by omega) (by omega) (by omega)
  rw [read_at _ (show c≤2*q+(q+d-c) by omega),
    show 2*q+(q+d-c)-c=n+q-2*c by omega,
    z,read_at _ (show d≤q+d-c by omega),show q+d-c-d=q-c by omega,v,
    read_lt _ (show q+d-c<d+l by omega),read_lt _ (show q+d-c<S by omega),
    read_lt _ (show q+d-c<2*d by omega),
    read_lt _ (show q+d-c<2*d+l by omega),read_lt _ (show q+d-c<d+S by omega),
    read_lt _ (show q+d-c<2*d+2*l by omega),read_lt _ (show q+d-c<q by omega),
    show 2*q+(q+d-c)=n+q-c by omega] at a
  omega

theorem n_floor (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (bad : q<c+d) : 0≤(eqpay b.h).coeff (n+q-2*c) := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  have low := b.h.hrow hs (lows lo) (same U (n+q+1))
    (by omega) (show n+q-2*c<n-p+(n-p) by omega) (by omega) (by omega)
  rw [sub_self,zero_mul,coeff_zero,(lo.right _) _ (by omega),
    read_low (lo.right _) (by omega)] at low
  have w := (board_bits b.h ht ol (show n+q-2*c<2*p+n by omega) (by omega)).1
  have z := (board_bits b.h ht ol (show n+q-2*c<3*p+n by omega) (by omega)).1
  have hh := b.h.bh (n+q-2*c)
  rw [eqpay,coeff_sub]
  rcases b.h.bf (n+q-2*c) with ft|ft
  · have bx := b.h.cost (n+q-2*c)
    rw [ft,Int.cast_zero] at bx
    have := bank_zero b.h (le_antisymm bx.2.1 bx.1)
    omega
  omega
end G112Audit
#check G112Audit.n_coupon
#print axioms G112Audit.n_coupon
#check G112Audit.n_floor
#print axioms G112Audit.n_floor
