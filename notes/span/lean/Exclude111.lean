import Remainder111
import Pair111
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G111
variable {U V W : ZP} {p q n d i j S : ℕ}
theorem excessFrom (b : Bridge U V U W) (c : Cut p q U V U W n)
    (a : (err p U V).coeff n=1) (z : (err q U W).coeff n=1) (far : 2*q<n)
    (lt : (err p U V*b.f.b.A).coeff (n+p)<(err q U W*b.f.b.A).coeff (n+p)) :
    ∃ k, 0<k ∧ k≤p ∧ W.coeff (n-q+k)=1 ∧ b.f.B.coeff (p-k)=1 ∧ V.coeff (n-p+k)=0 := by
  by_contra! no
  have st := c.st
  rw [coeff_mul,coeff_mul] at lt
  apply (not_le_of_gt lt)
  apply sum_le_sum
  rintro ⟨x,y⟩ hx
  have e : x+y=n+p := mem_antidiagonal.mp hx
  change (err q U W).coeff x*b.f.b.A.coeff y ≤ (err p U V).coeff x*b.f.b.A.coeff y
  rcases lt_trichotomy x n with l|l|l
  · rw [c.f _ l,c.g _ l]
  · rw [l,a,z]
  rcases b.f.lowBit c.hs (show y<p by omega) with zero|⟨one,h⟩
  · rw [zero,mul_zero,mul_zero]
  have atV : V.coeff (n-p)=1 := by
    have := errSign c.hs b.f.raw.hu b.f.raw.hv b.f.raw.u (n:=n) (by omega);omega
  have u := b.f.noFull (lt_of_le_of_lt (b.f.act_hit atV).2 (by linarith [b.f.raw.pos]))
    (i:=x-2*p) (by rw [show n-p-(x-2*p)=y by omega,h]) (by omega)
  have comp := no (x-n) (by omega) (by omega)
  rw [show n-q+(x-n)=x-q by omega,show p-(x-n)=y by omega,
    show n-p+(x-n)=x-p by omega] at comp
  rw [one,mul_one,mul_one,errat (by omega),errat (by omega),u]
  have v := b.f.raw.hv (x-p)
  have w := b.h.raw.hv (x-q)
  have d := b.h.raw.hu (x-2*q)
  by_cases wu : W.coeff (x-q)=1
  · have := comp wu h
    omega
  omega

theorem richBefore (b : Bridge U V U W) (x : Data U V W p q n d i j S) (l0 : p<i) (e : 3*p<n) :
    1-b.f.a < b.f.B.coeff (2*p) := by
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
    simp [z,x.gap b (show 0<t by omega) (by omega) (by omega)]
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

theorem noGain (b : Bridge U V U W) (x : Data U V W p q n d i j S)
    (a : (err p U V).coeff n=1) (l0 : p<i) (e : 3*p<n) :
    (err q U W*b.f.b.A).coeff (n+p) ≤ (err p U V*b.f.b.A).coeff (n+p) := by
  by_contra! lt
  have eq := x.at_n
  have pq := x.cut.st
  obtain ⟨k,hk,lk,w,z,off⟩ := excessFrom b x.cut a x.beta (by have := x.pos;omega) lt
  have w1 := (x.back b _).mp w
  have span := x.endpt
  have ij := x.ij
  have di := x.di
  have miss := x.form (n-p+k)
  have hv := (x.classify b a).1
  have ki : i+k=j := by omega
  have u : U.coeff i=1 := by omega
  have v := (x.form (p+j)).mpr (by omega)
  have l := twoCells b.f.raw.am b.f.raw.hb b.f.raw.bin
    (show i+2*p=p+j+(p-k) by omega) (show i≠p+j by omega)
  have uy := b.f.raw.hu (p+j)
  have vi := b.f.raw.hv i
  rw [realAct,realAct,u,v,Int.cast_one,z,mul_one] at l
  rcases uy with r|r <;> rcases vi with s|s <;> rw [r,s] at l <;> push_cast at l <;>
    linarith only [l,richBefore b x l0 e,b.f.raw.pos,mul_nonneg b.f.raw.pos.le (b.f.raw.hb (2*p))]

end G111
