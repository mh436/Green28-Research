import LaneCount112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

theorem lane_push (b : Bridge U V U W) (h : Window b p q n d i j S e)
    (et : e≤t) (tq : t≤q) (due : flag b.h.b.A t i ∨ flag b.h.b.A t j) :
    t<q ∧ b.h.K.coeff t=0 ∧ b.h.K.coeff (t-p)=0 ∧
    (flag b.h.b.A (t+(i-e)) i ∨ flag b.h.b.A (t+(i-e)) j) := by
  have ne := h.ne
  have a := h.data.at_n
  have st := h.data.cut.st
  have ph := h.data.cut.hs.pos
  have rel := h.data.rel
  have l := h.pe
  have ei := h.ei
  have di := h.data.di
  have ij := h.data.ij
  have sd := h.data.endpt
  have dp := h.data.pos
  have rd := h.rd
  have v := b.h.hrow h.data.cut.hs (lows h.data.cut.f) (same U (n+q))
    (by omega) (show 2*p+t<n-p+(n-p) by omega) (by omega) (by omega)
  rw [sub_self,zero_mul,coeff_zero,read_at _ (show 2*p≤2*p+t by omega),
    read_at _ (show 3*p≤2*p+t by omega),read_at _ (show p≤2*p+t by omega),
    (h.data.cut.f.right _) (2*p+t-p) (by omega),
    show 2*p+t-2*p=t by omega,show 2*p+t-3*p=t-p by omega,
    lightVal _ h.data.form b.f.raw.hv h.gap (by omega) ij (by omega) tq (by omega)] at v
  have pay : 1 ≤ read t i b.h.b.A+read t j b.h.b.A := by
    have x1 := read_flag b.h h.data.cut.ht (show t<q+i by omega)
    have x2 := read_flag b.h h.data.cut.ht (show t<q+j by omega)
    rcases due with m|m
    · rw [read_at _ m.1,m.2]; omega
    · rw [read_at _ m.1,m.2]; omega
  have u := b.h.k3 h.data.cut.ht h.data.cut.g (show t<n by omega) (by omega)
  have u' := b.h.k3 h.data.cut.ht h.data.cut.g (show t-p<n by omega) (by omega)
  have cost := b.h.bh (2*p+t)
  have neg : b.h.K.coeff (2*p+t)<0 := by omega
  have fact : b.h.F.coeff (2*p+t)=1 := by
    apply (b.h.bf _).resolve_left
    intro off
    have sub := b.h.cost (2*p+t)
    rw [off,Int.cast_zero] at sub
    exact neg.ne (bank_zero b.h (le_antisymm sub.2.1 sub.1))
  have w1 : W.coeff (q+d)=1 := (h.data.back b _).mpr (by omega)
  have w2 : W.coeff (q+(S-i))=1 := (h.data.back b _).mpr (by omega)
  obtain ⟨lim,achieve⟩ := lane_count b.h h.data.cut.ht w1 w2 dp (by omega)
    (show d+(t-e)<q by omega)
  have live := lane_eq b h et tq
  have atq := b.h.k2 h.data.cut.ht h.data.cut.g (show q<n by omega) (by omega)
  rw [(b.h.act_hit h.data.cut.ht.at_s).1] at atq
  have kt : b.h.K.coeff t=0 := by omega
  have tt : t<q := lt_of_le_of_ne tq (by intro eq;rw [eq,atq] at kt;omega)
  refine ⟨tt,kt,by omega,?_⟩
  rcases achieve (by omega) with ⟨a1,a2⟩|⟨a1,a2⟩
  · exact .inl ⟨by omega,by rw [show t+(i-e)-i=d+(t-e)-d by omega,a2]⟩
  exact .inr ⟨by omega,by rw [show t+(i-e)-j=d+(t-e)-(S-i) by omega,a2]⟩
end G112Audit
#check G112Audit.lane_push
#print axioms G112Audit.lane_push
