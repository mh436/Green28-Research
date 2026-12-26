import Shade112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

theorem paid_for (b : Bridge U V U W) (hs : First p V)
    (lo : Low (n+1) (err q U W)) (ge : 3*q≤n) (le : t≤p)
    (hi : 0 < (err q U W*b.f.b.A).coeff (n+t)) :
    b.f.K.coeff (n+t-q)=0 := by
  rw [err,mul_assoc,mul_comm (X^q),coeff_mul_X_pow',if_pos (by omega),coeff_mul] at hi
  by_contra ne
  refine (not_le_of_gt hi) (sum_nonpos ?_)
  rintro ⟨i,j⟩ ij
  have eq : i+j=n+t-q := mem_antidiagonal.mp ij
  change (dev q U W).coeff i * b.f.b.A.coeff j≤0
  by_cases l : i<n+1-q
  · rw [lows lo i l,zero_mul]
  rcases b.f.lowBit hs (show j<p by omega) with z|⟨z,w⟩
  · rw [z,mul_zero]
  have wh : W.coeff i=0 := by
    apply (b.h.raw.hv _).resolve_right
    intro hit
    exact ne (by rw [←eq];exact kernel_zero b hit w)
  rw [z,mul_one,dev,coeff_sub,mul_comm (X^q),coeff_mul_X_pow',if_pos (by omega),wh]
  have := b.f.raw.hu (i-q)
  omega

theorem cost_step (b : Bridge U V U W) (h : Data U V W p q n d i j S)
    (alpha : (err p U V).coeff n=0)
    (pos : 0 < (err p U V*b.h.b.A).coeff (n+(q-p))) :
    b.h.K.coeff (n+q-2*p)=0 ∧
    (err p U V*b.h.b.A).coeff (n+q)≤0 := by
  have ge := (zero_delay b h.cut h.beta alpha).1
  have sp := h.cut.hs.pos
  have st := h.cut.st
  have rel := h.rel
  have pre := h.cut.f.ext alpha
  have h1 := paid_for b.rev h.cut.ht pre ge (show q-p≤q by omega) pos
  change b.h.K.coeff (n+(q-p)-p)=0 at h1
  rw [show n+(q-p)-p=n+q-2*p by omega] at h1
  refine ⟨h1,le_of_not_gt ?_⟩
  intro pay
  have bad := paid_for b.rev h.cut.ht pre ge le_rfl pay
  change b.h.K.coeff (n+q-p)=0 at bad
  have z := b.h.hrow h.cut.hs (lows pre) (same U (n+q+1)) (by omega)
    (show n+q-p<n+1-p+(n+1-p) by omega) (by omega) (by omega)
  rw [sub_self,zero_mul,coeff_zero,read_at _ (show p≤n+q-p by omega),
    (pre.right b.h.b.A) (n+q-p-p) (by omega),read_at _ (show 2*p≤n+q-p by omega),
    read_at _ (show 3*p≤n+q-p by omega)] at z
  rw [show n+q-p=n+(q-p) by omega] at z bad
  have k2 := b.h.k3 h.cut.ht h.cut.g (show n+(q-p)-2*p<n by omega)
    (by have := h.cut.five;omega)
  have k3 := b.h.k3 h.cut.ht h.cut.g (show n+(q-p)-3*p<n by omega)
    (by have := h.cut.five;omega)
  have := b.h.bh (n+(q-p))
  omega
end G112Audit
#check G112Audit.paid_for
#print axioms G112Audit.paid_for
#check G112Audit.cost_step
#print axioms G112Audit.cost_step
