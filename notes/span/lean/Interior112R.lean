import Force112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

theorem inside (h : Data U V W p q n d i j S) :
    2*(p+d)<U.natDegree := by
  have := h.cut.st
  have := h.span
  have := h.endpt
  have := h.ij
  have := h.di
  omega

theorem solitary (b : Bridge U V U W) (h : Data U V W p q n d i j S)
    (alpha : (err p U V).coeff n=0) (small : U.natDegree<4*q+5) :
    ∃ k, i≤k ∧ k≤p+d ∧ U.coeff k=1 ∧
      (∀ t, 0<t → t≤p+d → U.coeff t=1 → t=k) ∧
      Low (p+d+1) (U-(1+X^k)) := by
  obtain ⟨k,kp,kl,w⟩ := filled b h alpha small
  have z := (first_longer b h).2
  have half := inside h
  have one (t : ℕ) (tp : 0<t) (tl : t≤p+d) (v : U.coeff t=1) : t=k := by
    rcases lt_trichotomy t k with lt|eq|lt
    · exact (G110.sole h.sym h.five b.f.raw.u tp lt (by omega) v w).elim
    · exact eq
    exact (G110.sole h.sym h.five b.f.raw.u kp lt (by omega) w v).elim
  refine ⟨k,le_of_not_gt (fun e => zero_ne_one ((z k kp e).symm.trans w)),kl,w,one,?_⟩
  intro t tl
  rw [coeff_sub,coeff_add,coeff_one,coeff_X_pow]
  have v := b.f.raw.hu t
  split_ifs with h0 hk hk
  · omega
  · rw [h0,b.f.raw.u];omega
  · rw [hk,w];omega
  have := one t (by omega) (by omega)
  omega

theorem gain_direct (b : Bridge U V U W) (h : Data U V W p q n d i j S)
    (yd : y<d) (yp : y<p) :
    (gain b.f).coeff (2*q+y) = b.f.b.A.coeff y := by
  have l := h.at_n
  have st := h.cut.st
  have vs := b.f.changeRow b.h h.cut.ht (h.cut.g.mono (show 2*q+y≤n by omega))
    (same U _) (by omega)
  rw [h.cut.g (2*q+y) (by omega),read_at _ (by omega),
    show 2*q+y-2*q=y by omega,read_lt _ (show 2*q+y<3*q by omega)] at vs
  have gap : Low (y+1) (U-1) := by
    intro k kl
    by_cases e : k=0
    · simp [e,b.f.raw.u]
    have di := h.di
    rw [coeff_sub,coeff_one,if_neg e,(first_longer b h).2 k (by omega) (by omega),sub_zero]
  have w := (gap.right b.f.b.A) y (by omega)
  rw [sub_mul,one_mul,coeff_sub,sub_eq_zero] at w
  change b.f.K.coeff y=_ at w
  rw [gain,coeff_sub]
  omega
end G112Audit
#check G112Audit.inside
#print axioms G112Audit.inside
#check G112Audit.solitary
#print axioms G112Audit.solitary
#check G112Audit.gain_direct
#print axioms G112Audit.gain_direct
