import FirstGap112R
import Pulse112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

theorem strict_j (b : Bridge U V U W) (h : Data U V W p q n d i j S)
    (alpha : (err p U V).coeff n=0) : n-2*p<j := by
  have y := (next_upper b h).1
  have ij := h.ij
  have pos := h.di
  have lt := h.small
  have l := h.cut.f.ext alpha
  by_contra! z
  have w := G110.before l (i:=i) (by omega)
  have g := G110.before l (i:=j) (by omega)
  exact G110.sole h.sym h.five b.f.raw.u (show 0<i by omega) ij (by omega)
    (w.symm.trans ((h.form _).mpr (by omega))) (g.symm.trans ((h.form _).mpr (by omega)))

theorem no_meet (b : Bridge U V U W) (h : Data U V W p q n d i j S)
    (small : U.natDegree<4*q+5)
    (a : V.coeff z=1) (f : W.coeff z=1) : False := by
  have sp := h.cut.hs.pos
  have pq := h.cut.st
  have rel := h.rel
  have m := G109.zone b h.cut.hs h.cut.ht
    (mem_support_iff.mpr (a.trans_ne one_ne_zero)) (mem_support_iff.mpr (f.trans_ne one_ne_zero))
  omega

theorem below_q (b : Bridge U V U W) (h : Data U V W p q n d i j S)
    (alpha : (err p U V).coeff n=0) (small : U.natDegree<4*q+5) :
    d<q := by
  have y := strict_j b h alpha
  have n0 := h.at_n
  have s := h.span
  have e := h.endpt
  have pq := h.cut.st
  have ij := h.ij
  have di := h.di
  have hp := h.cut.hs.pos
  have pos := h.pos
  have five := h.cut.five
  have low : d≤q := by
    by_contra! l
    have hit : V.coeff (p+i)=1 := (h.form _).mpr (by omega)
    have opp : W.coeff (p+i)=1 := (h.back b _).mpr (by omega)
    exact no_meet b h small hit opp
  by_contra! bad
  have base := (b.h.base h.cut.ht h.cut.g).2
  have t0 := b.h.k0
  have t1 := b.h.k2 (n:=q) h.cut.ht h.cut.g (by omega) (by omega)
  rw [(b.h.act_hit h.cut.ht.at_s).1] at t1
  rw [read_at _ (by omega),read_at _ (by omega),
      show n-2*q=q by omega,show n-3*q=0 by omega] at base
  have hh := b.h.changeRow b.f h.cut.hs h.cut.f (same U n) (by omega)
  have u := b.h.rd (k:=2*p) h.cut.ht h.cut.g (by omega) (by omega)
  have v := b.h.rd (k:=3*p) h.cut.ht h.cut.g (by omega) (by omega)
  have fact := h.beta
  have := b.h.bh n
  have := b.h.bf n
  omega
end G112Audit
#check G112Audit.strict_j
#print axioms G112Audit.strict_j
#check G112Audit.no_meet
#print axioms G112Audit.no_meet
#check G112Audit.below_q
#print axioms G112Audit.below_q
