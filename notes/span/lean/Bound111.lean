import Exclude111
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G111
variable {U V W : ZP} {p q n d i j S : ℕ}

theorem margin (b : Bridge U V U W) (x : Data U V W p q n d i j S)
    (a : (err p U V).coeff n=1) (l : p<i) : d+(j-i)≤p := by
  by_contra! fail
  have ij := x.ij
  have rel := x.rel
  have gap : i+p<d+j := by omega
  have le := far b x a
  have e : 3*p<n := by have := (x.classify b a).1;have := x.ij;omega
  have st := x.cut.st
  have nd := x.at_n
  have off := x.pos
  have c := x.cut
  have eq := b.f.frow c.hs (lows c.f) (show n+p<n-p+(n-p) by omega) (by omega)
  rw [read_at _ (by omega),read_at _ (by omega),read_at _ (by omega),
    Nat.add_sub_cancel,show n+p-2*p=n-p by omega,show n+p-3*p=n-2*p by omega,
    c.f.head,b.f.a0,mul_one,a] at eq
  have w := square b x l e gap le
  have bare := b.f.lowBit c.hs (show p-d<p by omega)
  have cmp := noGain b x a l e
  have bit := b.f.bf (n+p)
  have hat := b.f.bh (n+p)
  have z : n<5*p := by omega
  have t2 := pairRead b x le
  have sub := b.f.subtotal c.hs c.f (by omega) z a
  omega

theorem strict (b : Bridge U V U W) (x : Data U V W p q n d i j S)
    (a : (err p U V).coeff n=1) : d<p ∧ (i≤p ∨ d+(j-i)≤p) := by
  have lt := x.di
  have ij := x.ij
  by_cases l : i≤p
  · omega
  have := margin b x a (by omega)
  omega
end G111
#check G111.strict
#print axioms G111.strict
