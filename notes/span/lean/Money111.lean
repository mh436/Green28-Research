import Split110
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G111
variable {U V W : ZP} {p q n d i j S : ℕ}
theorem rich (b : Bridge U V U W) (x : Data U V W p q n d i j S) (far : p<d) :
    1-b.f.a < b.f.B.coeff (2*p) := by
  have st := x.cut.st
  have h := x.at_n
  have p0 := x.cut.hs.pos
  have eq := b.f.drift x.cut.f (show p≤2*p by omega) (by omega)
  have pay := b.f.push x.cut.f (show p≤2*p by omega) (by omega)
    (by rw [show 2*p-p=p by omega];exact (b.f.act_hit x.cut.hs.at_s).1) x.cut.hs
  rw [show 2*p-p=p by omega,pay.1,Int.cast_one] at eq
  have l : Low (p+1) (liftR U-1) := by
    intro t lt
    rw [coeff_sub,lift_coeff,coeff_one]
    by_cases z : t=0
    · simp [z,b.f.raw.u]
    simp [z,x.lead b (show 0<t by omega) (by omega)]
  have z := l.mul_zero (Q:=b.f.B) (j:=2*p) (by
    intro k kl ke ne
    apply (b.f.below x.cut.hs (show 2*p-k<p by omega)).1.resolve_right
    intro bad
    have u := b.f.noFull pay.2 bad ke
    rw [coeff_sub,lift_coeff,u,coeff_one,if_neg (show k≠0 by omega)] at ne
    simp at ne)
  rw [sub_mul,one_mul,coeff_sub,sub_eq_zero] at z
  change b.f.money (2*p)=_ at z
  rw [←z]
  linarith only [eq,mul_lt_mul_of_pos_left
    ((b.f.act_hit x.cut.hs.at_s).2.trans_lt (show 1-b.f.a<1 by linarith [b.f.raw.pos])) b.f.raw.pos]
end G111
