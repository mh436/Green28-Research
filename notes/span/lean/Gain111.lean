import Normalize110
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit
namespace G111
variable {U V W : ZP} {p q n d i j S : ℕ}
theorem gain (b : Bridge U V U W) (c : Cut p q U V U W n)
    (a : (err p U V).coeff n=1) (far : 2*q+p<n) :
    (err p U V*b.f.b.A).coeff (n+p) < (err q U W*b.f.b.A).coeff (n+p) := by
  have st := c.st
  have p0 := c.hs.pos
  have le := c.five
  have v := b.f.frow c.hs (lows c.f) (show n+p<n-p+(n-p) by omega) (by omega)
  rw [read_at _ (by omega),read_at _ (by omega),read_at _ (by omega),
    Nat.add_sub_cancel,show n+p-2*p=n-p by omega,show n+p-3*p=n-2*p by omega,
    c.f.head,b.f.a0,mul_one,a] at v
  have w := b.f.hrow c.ht (lows c.g) (G110.same U (n+1)) (by omega)
    (show n+p<n-q+(n-q) by omega) (by omega) (by omega)
  rw [sub_self,zero_mul,coeff_zero,read_at _ (show q≤n+p by omega),
    (c.g.right b.f.b.A) (n+p-q) (by omega)] at w
  have t3 := b.f.readMax (i:=n+p) (k:=3*q) c.hs c.f (by omega) (by omega)
  have f := b.f.bf (n+p)
  have h := b.f.bh (n+p)
  rcases le.eq_or_lt with z|z
  · obtain ⟨b4,b3,b2⟩ := b.apex c z a
    omega
  have r := b.f.subtotal c.hs c.f (by omega) z a
  have t2 := b.f.readMax (i:=n+p) (k:=2*q) c.hs c.f (by omega) (by omega)
  omega

theorem excess (b : Bridge U V U W) (c : Cut p q U V U W n)
    (a : (err p U V).coeff n=1) (z : (err q U W).coeff n=1) (far : 2*q+p<n) :
    ∃ k, 0<k ∧ k≤p ∧ W.coeff (n-q+k)=1 ∧ b.f.B.coeff (p-k)=1 ∧ V.coeff (n-p+k)=0 := by
  by_contra! no
  have st := c.st
  have lt := gain b c a far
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
end G111
#check G111.excess
#print axioms G111.excess
