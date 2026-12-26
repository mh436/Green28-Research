import ICredit112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem short_cube_gap (b : Bridge U V U W) (h : PairI b p q n d i j S c m l r) (wide : r<l) :
    (V^3*b.h.b.A).coeff (n+q)=b.h.b.A.coeff (i+r) ∧
    (W^3*b.h.b.A).coeff (n+q)≥3 := by
  obtain ⟨dp,ri,ij,ir,qp,ii,cl,md,st,c2,cp,sd,ne,nj,deg⟩ := param_i b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  have u := cube_seven h.data.form b.f.raw.hv (by omega) ij (by omega)
    (show i+r<j+j by omega) (by omega) (by omega) b.h.b.A
  rw [read_at _ (show i≤i+r by omega),Nat.add_sub_cancel_left,(wide_cash b h wide).2.2.2,
    read_lt _ (show i+r<j by omega),read_lt _ (show i+r<S by omega),
    read_lt _ (show i+r<2*i by omega),read_lt _ (show i+r<i+j by omega),
    read_lt _ (show i+r<3*i by omega),show 3*p+(i+r)=n+q by omega] at u
  have z := cube_seven (h.data.back b) b.h.raw.hv dp (by omega) (by omega)
    (show d<S-i+(S-i) by omega) (by omega) (by omega) b.h.b.A
  rw [read_at _ le_rfl,Nat.sub_self,b.h.a0,read_lt _ (show d<S-i by omega),
    read_lt _ (show d<S by omega),read_lt _ (show d<2*d by omega),
    read_lt _ (show d<d+(S-i) by omega),read_lt _ (show d<3*d by omega),
    show 3*q+d=n+q by omega] at z
  have := low_bit b.h ht (show d<q by omega)
  omega

set_option maxHeartbeats 650000 in
theorem span_i (b : Bridge U V U W) (h : PairI b p q n d i j S c m l r) : d+r+2*l≤p := by
  obtain ⟨dp,ri,ij,ir,qp,ii,cl,md,st,c2,cp,sd,ne,nj,deg⟩ := param_i b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  by_contra! bad
  have wide : r<l := by omega
  have cmp := i_cap b h wide
  have t := at_cubic b.h ht hs (heavy_quiet h.hc b.f.raw.hu)
    (show n+q<3*q+c by omega) (by omega)
  have s := shift_square b h b.h.b.A (show n≤n+q by omega)
  obtain ⟨atw,sum,qi,tr⟩ := wide_cash b h wide
  rw [show n+q-2*q=q+d by omega,show n+q-2*p=q+i by omega,
    Nat.add_sub_cancel_left,atw,read_at _ (show i≤q by omega),qi,
    read_lt _ (show q<i+2*l by omega),read_lt _ (show q<i+2*(l+d) by omega)] at s
  have a := (small_mark b.h ht (show q<d+q by omega)).1
  have aa := (small_mark b.h ht (show q<d+2*l+q by omega)).1
  have ab := (small_mark b.h ht (show q<d+2*j+q by omega)).1
  obtain ⟨v,w⟩ := short_cube_gap b h wide
  omega

theorem ice_limits (b : Bridge U V U W) (h : PairI b p q n d i j S c m l r) :
    d+r+2*l≤p ∧ j<p ∧ S+r<2*p ∧ p+S+r<n ∧ m<2*p := by
  obtain ⟨dp,ri,ij,ir,qp,ii,cl,md,st,c2,cp,sd,ne,nj,deg⟩ := param_i b h
  have := span_i b h
  omega
end G112Audit
#check G112Audit.short_cube_gap
#print axioms G112Audit.short_cube_gap
#check G112Audit.span_i
#print axioms G112Audit.span_i
#check G112Audit.ice_limits
#print axioms G112Audit.ice_limits
