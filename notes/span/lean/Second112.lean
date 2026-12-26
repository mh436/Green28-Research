import Square112
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110 G111
namespace G112
variable {U V W : ZP} {p q n d i j S : ℕ}
theorem second (b : Bridge U V U W) (x : Data U V W p q n d i j S)
    (m : n=2*p+j) (a : (err p U V).coeff n=1) : i<p := by
  have lt := (strict b x a).1
  have one : U.coeff i=1 := by have := (x.classify b a).1;have := x.ij;omega
  have ij := x.ij
  have rel := x.rel
  have st := x.cut.st
  have nd := x.at_n
  have off := x.pos
  have di := x.di
  have p0 := x.cut.hs.pos
  by_contra! ge
  have cp := (advance b x.cut.hs).2.1 0 (.inl b.f.raw.u)
  rw [zero_add] at cp
  have l : p<i := by by_contra! k;rw [show i=p by omega] at one;omega
  have gap : Low i (U-1) := by
    intro k kl
    by_cases z : k=0
    · simp [z,b.f.raw.u]
    rw [coeff_sub,coeff_one,if_neg z,x.gap b (by omega) kl (by omega),sub_zero]
  have c := x.cut
  have eq := b.f.frow c.hs (lows c.f) (show n+p<n-p+(n-p) by omega) (by omega)
  rw [read_at _ (by omega),read_at _ (by omega),read_at _ (by omega),
    Nat.add_sub_cancel,show n+p-2*p=n-p by omega,show n+p-3*p=n-2*p by omega,
    c.f.head,b.f.a0,mul_one,a] at eq
  have r := exactSquare b.f.swap' b.f.raw.u c.g c.ht.low (gap.mono (by omega))
    (gap.mono (by omega)) st.le (by omega)
  rw [read_at _ (show q≤n+p by omega),(c.g.right b.f.b.A) (n+p-q) (by omega)] at r
  have lim := longLimit b x m.symm l one
  have bit := b.f.bf (n+p)
  have hat := b.f.bh (n+p)
  have t2 := pairRead b x lt.le
  have sub := b.f.subtotal c.hs c.f (by omega) (by omega) a
  unfold Side.K at sub t2 eq
  omega
end G112
#check G112.second
#print axioms G112.second
