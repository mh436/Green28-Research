import Shape110
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

theorem zero_delay (b : Bridge U V U W) (c : Cut p q U V U W n)
    (beta : (err q U W).coeff n=1) (a : (err p U V).coeff n=0) :
    3*p≤n ∧ n<5*p ∧ b.f.K.coeff n = -1 ∧ read n (3*p) b.f.K=1 := by
  have st := c.st
  have sp := c.hs.pos
  have lt : n<5*p := by have := G110.up b c beta;omega
  have np := (b.exactAt c).1
  have h := b.f.changeRow b.h c.ht c.g (same U n) np
  have r := b.f.rd (k:=2*q) c.hs c.f (by omega) (by omega)
  have s := b.f.rd (k:=3*q) c.hs c.f (by omega) (by omega)
  have hb := b.f.bh n
  have fb := b.f.bf n
  obtain ⟨q0,f⟩ := b.f.base c.hs c.f
  have j := b.f.rd (k:=3*p) c.hs c.f (by omega) (by omega)
  have k := b.f.rd (k:=2*p) c.hs c.f (by omega) (by omega)
  have v : read n (3*p) b.f.K=1 ∧ b.f.K.coeff n= -1 := by
    by_cases hn : (U*b.f.b.Q).coeff n=0
    · omega
    have := (b.f.hit hn).1
    omega
  have ge : 3*p≤n := by
    by_contra! l
    rw [read_lt _ l] at v
    omega
  exact ⟨ge,lt,v.2,v.1⟩

theorem paid (f : Side U V U W) (hs : First p V)
    (low : Low n (err p U V)) (plus : (err p U V).coeff n=1)
    (lt : n<5*p) : 1 ≤ f.K.coeff (n-p)+f.K.coeff (n-2*p) := by
  rcases le_or_gt (3*p) n with ge|small
  · exact f.subtotal hs low ge lt plus
  obtain ⟨g,sg⟩ := errSign hs f.raw.hu f.raw.hv f.raw.u (plus.trans_ne one_ne_zero)
  have bit := f.k3 hs low (show n-2*p<n by omega) (by omega)
  have hit := (f.act_hit (show V.coeff (n-p)=1 by omega)).1
  rw [f.k2 (n:=n-p) hs low (by omega) (by omega),hit]
  omega

theorem pressure (f : Side U V U W) (hs : First p V)
    (low : Low n (err p U V)) (plus : (err p U V).coeff n=1)
    (ge : 3*p<n) (lt : n<5*p) : f.K.coeff (n+p)≤ -5 := by
  have hp := hs.pos
  have l := (errSign hs f.raw.hu f.raw.hv f.raw.u (plus.trans_ne one_ne_zero)).1
  have income := f.income hs low plus l
  have pay := paid f hs low plus lt
  have z := f.frow hs (lows low) (show n+p<n-p+(n-p) by omega) (by omega)
  rw [read_at _ (by omega),read_at _ (by omega),read_at _ (by omega),
    Nat.add_sub_cancel,show n+p-2*p=n-p by omega,show n+p-3*p=n-2*p by omega,
    low.head,f.a0,mul_one,plus] at z
  have := f.bf (n+p)
  omega
end G112Audit
#check G112Audit.zero_delay
#print axioms G112Audit.zero_delay
#check G112Audit.paid
#print axioms G112Audit.paid
#check G112Audit.pressure
#print axioms G112Audit.pressure
