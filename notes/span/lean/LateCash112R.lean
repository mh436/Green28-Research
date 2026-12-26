import LateBase112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
theorem lag_off (b : Bridge U V U W) (hs : First p V)
    (lo : Low n (err p U V)) (pn : 2*p<n)
    (gap : Low (p+1) (U-1)) (l : i+j<2*p)
    (v : W.coeff i=1) (w : b.f.B.coeff j=1) :
    (lag b.f).coeff (i+j)=0 := by
  have z := shifted_zero b v w
  have k := b.f.k2 hs lo (show i+j<n by omega) l
  rw [bank_zero b.f z] at k
  exact ((range_lag b.f hs lo pn gap l).2.2.2.1 (by rw [z];norm_num)).trans k.symm

theorem collect_lag (f : Side U V U W) (hs : First p V)
    (lo : Low n (err p U V)) (pn : 2*p<n)
    (gap : Low (p+1) (U-1)) (l : t<2*p)
    (val : (lag f).coeff t=1) (nb : f.B.coeff t≠1) :
    ∃ i j, V.coeff i=1 ∧ f.B.coeff j=1 ∧ t=i+j := by
  obtain ⟨e,r⟩ := (range_lag f hs lo pn gap l).2.2.1 val
  have mass := f.mass t
  rw [r,Int.cast_one] at mass
  by_contra! none
  have away : (liftR V*f.B).coeff t=0 := by
    apply (low_lift hs.low).mul_zero
    intro k pk kl nz
    rw [lift_coeff] at nz
    have lit := (f.raw.hv k).resolve_left (fun z => nz (by rw [z,Int.cast_zero]))
    apply (f.below hs (show t-k<p by omega)).1.resolve_right
    exact fun u => none k (t-k) lit u (by omega)
  rw [away,mul_zero,add_zero] at mass
  exact nb (e.trans mass)

theorem open_cell (f : Side U V U W) (v : V.coeff i=1) (w : 0<f.B.coeff j) :
    f.F.coeff (i+j)=1 := by
  have e := f.mass (i+j)
  have cs := f.cost (i+j)
  have h := pair_le (bitNN f.raw.hv) f.raw.hb i j
  rw [lift_coeff,v,Int.cast_one,one_mul] at h
  apply (f.bf _).resolve_left
  intro off
  rw [off,Int.cast_zero] at e
  linarith only [e,cs.1,mul_pos f.raw.pos (w.trans_le h)]

theorem void_under (b : Bridge U V U W) (hs : First p V)
    (v : W.coeff i=1) (w : b.f.B.coeff j=1) (lt : i+j<3*p) :
    b.f.F.coeff (i+j)=0 := by
  apply (b.f.bf _).resolve_right
  intro hit
  have pos := G109.early b.f.raw b.f.ind b.f.cubic hs lt
    (by rw [b.f.eq,lift_coeff,hit,Int.cast_one])
  exact pos.ne (shifted_zero b v w).symm
end G112Audit
#check G112Audit.lag_off
#print axioms G112Audit.lag_off
#check G112Audit.collect_lag
#print axioms G112Audit.collect_lag
#check G112Audit.open_cell
#print axioms G112Audit.open_cell
#check G112Audit.void_under
#print axioms G112Audit.void_under
