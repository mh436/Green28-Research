import JShort112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem heavy_doubled (f : Side U V U W) (hs : First p V)
    (uc : U.coeff c=1) : f.F.coeff (2*p+c)=1 := by
  rw [two_mul]
  exact positiveB f uc (two_pos f.b f.raw f.ind f.head hs.at_s hs.low)

theorem directional (b : Bridge U V U W) (h : PairJ b p q n d c j S m l) : p+l<q := by
  obtain ⟨dp,dc,cj,cp,st,rel,ne,nj,sd,cl,deg,md⟩ := param_j b h
  obtain ⟨_,vc,_,_,_,wd,_⟩ := light_zeros b h
  by_contra! hi
  have far : q<p+l := by
    by_contra! small
    exact no_meet b h.data h.short vc (by rwa [show p+c=q+d by omega])
  have ht := h.data.cut.ht
  have lo := h.data.cut.g
  have uc := (h.hc.2.2.2 c).mpr (by omega)
  have force := heavy_doubled b.h ht uc
  have z := long_pair b h (charge_eq b.h) (show c<m by omega) (by omega) (by omega)
  have init := long_first b h (charge_eq b.h) (show 0<d by omega)
  rw [Nat.add_zero,b.h.a0] at init
  have off := low_bank_zero b.h ht (show c<q by omega)
    (by have v := b.h.free uc (by omega);linarith)
  rw [read_at _ (show c≤2*q+c by omega),Nat.add_sub_cancel,init,off,
    read_lt _ (show c<d+l by omega),read_lt _ (show c<S by omega),
    read_lt _ (show c<2*d+l by omega),read_lt _ (show c<d+S by omega),
    read_lt _ (show c<2*d+2*l by omega),read_lt _ (show c<q by omega)] at z
  let k := c+2*(q-p)
  have k0 : k=c+2*(q-p) := rfl
  have e := short_read b h b.h.swap' (show k<2*j by omega) (by omega) (by omega)
  rw [show 2*p+k=2*q+c by omega,
    read_change _ (j:=c) (y:=d) (show k+d=c+j by omega),
    read_change _ (j:=c) (y:=2*d) (show k+2*d=c+S by omega)] at e
  have k₁ := b.h.k3 ht lo (show k<n by omega) (by omega)
  have k₂ := b.h.rd ht (lo.mono (show k≤n by omega)) (k:=p) (by omega) (by omega)
  have pay : 0≤read c (2*d) b.h.b.A := by
    rcases every_read b.h ht (show c<2*d+q by omega) with r|⟨r,_⟩ <;> rw [r] <;> norm_num
  have lim := b.h.bh (2*q+c)
  unfold eqpay Side.K at *
  rw [coeff_sub] at z e
  omega
end G112Audit
#check G112Audit.heavy_doubled
#print axioms G112Audit.heavy_doubled
#check G112Audit.directional
#print axioms G112Audit.directional
