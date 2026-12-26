import DTally112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l m c u v x a g : ℕ} {Y A : ZP}

theorem low_partner (f : Side U V U W) (hs : First p V)
    (lo : Low n (err p U V)) (ln : t<n) (tp : t<2*p)
    (z : read t k f.K=0) : real_read t k f.B=0 := by
  rcases le_or_gt k t with y|y
  · rw [read_at _ y,f.k2 hs lo (by omega) (by omega)] at z
    rw [real_at _ y,(closed_ledger f z).2]
  exact real_before _ y

theorem d_clip (b : Bridge U V U W) (h : MatchD b p q n d c j S m l r x) (jq : q<j) (margin : q+d<2*c) :
    c+d≤q ∧ b.h.B.coeff (q-c-d)=1 ∧
    real_read q l b.h.B=0 ∧ real_read q (d+l) b.h.B=0 ∧
    b.h.B.coeff (q-d)=0 := by
  obtain ⟨dp,dc,cj,cq,ri,qp,rp,xe,xd,xp,ej,cl,sd,ne,nx,md,deg⟩ := param_d b h
  have hs := h.data.cut.hs
  have ht := h.data.cut.ht
  have lo := h.data.cut.f
  have ol := h.data.cut.g
  have v := core_high b h jq
  have z := d_tally b h jq margin
  have pay := (enough_pay b.h (t:=n+q)).2.2
  have v1 := (board_bits b.h ht ol (show q<l+n by omega) (by omega)).1
  have v2 := (board_bits b.h ht ol (show q<d+l+n by omega) (by omega)).1
  have v3 := (board_bits b.h ht ol (show q<d+2*l+n by omega) (by omega)).1
  have v4 := b.h.k3 ht ol (show q-d<n by omega) (by omega)
  have u := (small_mark b.h ht (show q-c<d+q by omega)).2
  obtain ⟨a,e,g⟩ := mark_is b.h ht (show q-c<d+q by omega) (by omega)
  have uc := (h.hc.2.2.2 c).mpr (by omega)
  have off := positiveB b.h uc (show 0<b.h.B.coeff a by rw [g];norm_num)
  rw [show a+c=q-d by omega,← b.h.k2 ht ol (by omega) (by omega)] at off
  have first : b.h.B.coeff (q-d)=0 := by
    have row := real_full b.h h.hc (q-d)
    rw [real_at _ (show c≤q-d by omega),show q-d-c=a by omega,g] at row
    have ht0 := (b.h.cost (q-d)).2.1.trans (b.h.cost (q-d)).2.2
    linarith only [b.h.raw.hb (q-d),row,ht0,real_nonneg b.h (q-d) m,
      real_nonneg b.h (q-d) (2*m-c),real_nonneg b.h (q-d) (2*m)]
  refine ⟨by omega,by rwa [show q-c-d=a by omega],?_,?_,first⟩
  · exact low_partner b.h ht ol (by omega) (by omega) (by omega)
  exact low_partner b.h ht ol (by omega) (by omega) (by omega)
end G112Audit
#check G112Audit.low_partner
#print axioms G112Audit.low_partner
#check G112Audit.d_clip
#print axioms G112Audit.d_clip
