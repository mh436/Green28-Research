import LateCash112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

open G111
variable {l : ℕ}

theorem every_read (f : Side U V U W) (hs : First p V) (lo : t<k+p) :
    read t k f.b.A=0 ∨ read t k f.b.A=1 ∧ ∃ z, t=k+z ∧ f.B.coeff z=1 := by
  rcases read_flag f hs (show t<p+k by omega) with l|⟨l,u,a⟩
  · exact .inl l
  exact .inr ⟨l,t-k,by omega,
    ((f.lowBit hs (show t-k<p by omega)).resolve_left (a.trans_ne one_ne_zero)).2⟩

theorem lag_to_coin (b : Bridge U V U W) (h : LateCase b p q n d i j S)
    (lo : t<k+p) :
    read t k (lag b.f)=0 ∨ read t k (lag b.f)=1 ∧ ∃ z, t=k+z ∧ b.f.B.coeff z=1 := by
  by_cases le : k≤t
  · have a := low_lag b.f h.gap (t-k) (by omega)
    rw [coeff_sub,sub_eq_zero] at a
    have z := every_read b.f h.data.cut.hs lo
    rwa [read_at _ le,a,←read_at _ le]
  exact .inl (read_lt _ (by omega))

theorem lag_or_shadow (b : Bridge U V U W) (h : LateCase b p q n d i j S)
    (w : W.coeff y=1) (lt : t<2*p) (early : z<k+p)
    (dist : ∀ u, z=k+u → t=y+u) :
    (lag b.f).coeff t+read z k b.f.b.A≤1 := by
  have nd := h.data.at_n
  have st := h.data.cut.st
  have dp := h.data.pos
  have u := range_lag b.f h.data.cut.hs h.data.cut.f (by omega) h.gap lt
  rcases every_read b.f h.data.cut.hs early with zero|⟨one,s,eq,m⟩
  · omega
  have k := dist s eq
  rw [k,lag_off b h.data.cut.hs h.data.cut.f (by omega) h.gap (by omega) w m,one]
  omega

theorem exact_lag (b : Bridge U V U W) (h : LateCase b p q n d i j S)
    (lt : t<p) (ch : t=i ∨ t=j ∨ t=S) :
    (lag b.f).coeff (p+t)=1 ∧ b.f.B.coeff (p+t)=1-b.f.a := by
  have nd := h.data.at_n
  have st := h.data.cut.st
  have dp := h.data.pos
  have v := unit_payment b.f h.data.cut.hs h.data.cut.f (by omega) h.gap
    (show p+t+0<2*p by omega) ((h.data.form _).mpr (by omega)) b.f.raw.b
  simpa using v
end G112Audit
#check G112Audit.every_read
#print axioms G112Audit.every_read
#check G112Audit.lag_to_coin
#print axioms G112Audit.lag_to_coin
#check G112Audit.lag_or_shadow
#print axioms G112Audit.lag_or_shadow
#check G112Audit.exact_lag
#print axioms G112Audit.exact_lag
