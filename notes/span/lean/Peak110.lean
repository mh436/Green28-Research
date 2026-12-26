import Front109R
import Turn109R
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit
namespace G110
variable {U V W : ZP} {p q n : ℕ}
theorem same (U : ZP) (n : ℕ) : Low n (U-U) := by intro j _; simp

theorem down (d : Bridge U V U W) (c : Cut p q U V U W n)
    (neg : (err q U W).coeff n = -1) :
    (err p U V).coeff n = -1 := by
  have hq := c.st
  have lim := c.five
  have hn := (d.exactAt c).1
  have a := d.h.crest c.ht c.g (by omega) (.inr (by omega)) (by omega)
  have eq := d.h.changeRow d.f c.hs c.f (same U n) hn
  have r := d.h.rd (k:=2*p) c.ht c.g (by omega) (by omega)
  have s := d.h.rd (k:=3*p) c.ht c.g (by omega) (by omega)
  have y := d.h.bh n
  have b := errSign (n:=n) c.hs d.f.raw.hu d.f.raw.hv d.f.raw.u
  by_cases l : (err p U V).coeff n=0
  · omega
  have t := b l
  omega

theorem up (d : Bridge U V U W) (c : Cut p q U V U W n)
    (pos : (err q U W).coeff n = 1) :
    (err p U V).coeff n=1 ∨ ((err p U V).coeff n=0 ∧ n<5*p) := by
  have hq := c.st
  have lim := c.five
  have hn := (d.exactAt c).1
  have eq := d.f.changeRow d.h c.ht c.g (same U n) hn
  have r := d.f.rd (k:=2*q) c.hs c.f (by omega) (by omega)
  have s := d.f.rd (k:=3*q) c.hs c.f (by omega) (by omega)
  have y := d.f.bh n
  by_cases nz : (err p U V).coeff n≠0
  · have t := errSign c.hs d.f.raw.hu d.f.raw.hv d.f.raw.u nz
    by_contra h
    have a := d.f.crest c.hs c.f lim (.inr nz) (by omega)
    omega
  by_cases h : n=5*p
  · have a := d.f.crest c.hs c.f lim (.inl h) (by omega)
    omega
  omega
end G110
#check G110.down
#print axioms G110.down
#check G110.up
#print axioms G110.up
