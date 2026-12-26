import OnlyLast112R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

theorem in_balance (f : Side U V U W) (hs : First p V) {R P : ZP} {l : ℕ}
    (eq : U=P+R) (lo : Low l R) (small : t<l+p) :
    (f.K.coeff t:ℝ)-((P*f.b.A).coeff t:ℝ)=f.money t-(liftR P*f.B).coeff t := by
  have h := ((low_lift lo).prod (f.b0 hs).1) t small
  have q : (liftR (R*f.b.A)).coeff t=(liftR R*f.B).coeff t := by
    rw [mul_sub,coeff_sub,sub_eq_zero] at h
    rw [show liftR (R*f.b.A)=liftR R*liftR f.b.A by simp [liftR],←h]
  rw [lift_coeff] at q
  simp only [Side.K,Side.money,eq,add_mul,show liftR (P+R)=liftR P+liftR R by simp [liftR],
    coeff_add,Int.cast_add]
  linarith only [q]

theorem coin_low (b : Bridge U V U W) (h : Window b p q n d i j S e)
    (sm : t<2*p) :
    0≤b.f.b.A.coeff t ∧ b.f.b.A.coeff t≤1 ∧
      (b.f.b.A.coeff t=1 → 0<b.f.B.coeff t) := by
  have ne := h.ne
  have pe := h.pe
  have st := h.data.cut.st
  have l := in_balance b.f h.data.cut.hs (show U=1+(U-1) by ring) h.gap
    (show t<q+1+p by omega)
  rw [one_mul,show liftR 1=1 by simp [liftR],one_mul,b.f.k2 h.data.cut.hs
    h.data.cut.f (by omega) sm] at l
  have hi := b.f.part b.f.raw.u (show 0≤t by omega)
  rw [Nat.sub_zero] at hi
  obtain ⟨a,c,z⟩ := b.f.cost t
  have lb : 0≤(b.f.b.A.coeff t:ℝ) := by linarith only [l,c,b.f.raw.hb t]
  have ub : (b.f.b.A.coeff t:ℝ)≤1 := by linarith only [l,hi,z]
  refine ⟨by exact_mod_cast lb,by exact_mod_cast ub,?_⟩
  intro one
  by_contra! no
  have off := le_antisymm no (b.f.raw.hb _)
  have t1 := b.f.b.entry t
  rw [off] at t1
  have z1 := b.f.ind (b.f.b.A.coeff t+b.f.b.Q.coeff t) (-b.f.b.P.coeff t)
    (b.f.b.Q.coeff t) (by push_cast;norm_num at t1;linarith only [t1])
  omega
end G112Audit
#check G112Audit.in_balance
#print axioms G112Audit.in_balance
#check G112Audit.coin_low
#print axioms G112Audit.coin_low
