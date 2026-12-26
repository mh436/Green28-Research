import ERoom112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem f_seed (b : Bridge U V U W) (h : Data U V W p q n d i j S)
    (hc : Heavy U c m) (dc : d<c) (np : 3*p<n) :
    b.f.B.coeff (3*p-2*q)=1 := by
  have hs := h.cut.hs
  have ht := h.cut.ht
  have lo := h.cut.f
  have ol := h.cut.g
  have sp := hs.pos
  have st := h.cut.st
  have rel := h.rel
  have ne := h.at_n
  have led := (b.f.pre hs lo np).2
  rw [read_at _ (show 2*p≤3*p by omega),show 3*p-2*p=p by omega,read_at _ le_rfl,
    Nat.sub_self,b.f.k2 hs lo (show p<n by omega) (by omega),(b.f.act_hit hs.at_s).1,
    Side.K,coeff_mul_zero,b.f.raw.u,b.f.a0] at led
  have z := b.f.changeRow b.h ht (ol.mono np.le) (same U (3*p)) (by omega)
  rw [ol _ np,sub_self,read_lt _ (show 3*p<3*q by omega),
      read_at _ rel,Side.K,inner_k hc b.f.raw.hu _ (show 3*p-2*q<m by have := hc.2.1;omega),
      read_lt _ (show 3*p-2*q<c by omega)] at z
  have f := b.f.bf (3*p)
  have y := b.f.bh (3*p)
  exact ((b.f.lowBit hs (show 3*p-2*q<p by omega)).resolve_left (by omega)).2

theorem f_from_seed (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (xx : 0<x) (inner : 2*d<c+x) :
    2≤(gain b.f).coeff (3*p+d) := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  have seed := f_seed b h.data h.hc dc (by omega)
  have v := d_pair b h (gain_id b.f) (show d+(d-x)<m by omega) (by omega) (by omega)
  rw [read_low (k:=c) (gain_low b.f ht) (show 2*q+(d+(d-x))<2*q+c by omega),
     read_at _ (show d≤d+(d-x) by omega),Nat.add_sub_cancel_left,
     show d-x=3*p-2*q by omega,low_bank_one b.f hs (by omega) seed,
     show 2*q+(d+(3*p-2*q))=3*p+d by omega] at v
  have z := low_nonnegative b.f hs (heavy_quiet h.hc b.f.raw.hu) lo
    (show d+(3*p-2*q)<c+p by omega) (by omega) (by omega)
  have z0 := (small_mark b.f hs (show d+(3*p-2*q)<d+l+p by omega)).1
  have z1 := (small_mark b.f hs (show d+(3*p-2*q)<S+p by omega)).1
  have z2 := (small_mark b.f hs (show d+(3*p-2*q)<2*d+p by omega)).1
  have z3 := (small_mark b.f hs (show d+(3*p-2*q)<2*d+l+p by omega)).1
  have z4 := (small_mark b.f hs (show d+(3*p-2*q)<d+S+p by omega)).1
  have z5 := (small_mark b.f hs (show d+(3*p-2*q)<2*d+2*l+p by omega)).1
  have z6 := (small_mark b.f hs (show d+(3*p-2*q)<q+p by omega)).1
  omega
end G112Audit
#check G112Audit.f_seed
#print axioms G112Audit.f_seed
#check G112Audit.f_from_seed
#print axioms G112Audit.f_from_seed
