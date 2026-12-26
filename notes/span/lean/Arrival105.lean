import Next105
import Five105

noncomputable section
open Polynomial Finset G103.Poly G104
namespace G105
variable {U V R W F H A : ZP} {s t i j k n p q : ℕ}

namespace Bridge
variable (d : Bridge U V R W)
include d
set_option maxHeartbeats 600000 in
theorem arrives (c : Cut s t U V R W n) : (err t R W).coeff n≠0 := by
  intro h
  obtain ⟨plus,ng⟩ := d.solo c h
  have s0 := c.hs.pos
  have st := c.st
  have le := c.five
  have e := d.f.income c.hs c.f plus (by omega)
  have r := d.expense c.hs c.ht c.st ng (c.g.ext h)
  have a := (d.f.k5 c.hs c.f (show n-s<n by omega) (by omega)).1
  have q0 := d.f.qrow (lows c.f) (show n+s<n-s+(n-s) by omega)
  rw [read_at _ (by omega),show n+s-2*s=n-s by omega] at q0
  have hp : (U*d.f.b.Q).coeff (n+s)≠0 := by omega
  have row := (d.f.hit hp).1
  have eq := (d.exactAt c).2.2.2
  have pay := (d.clear c.hs hp eq (by omega)).2.2
  have v := d.f.frow c.hs (lows c.f) (show n+s<n-s+(n-s) by omega) (by omega)
  rw [row,read_at _ (by omega),read_at _ (by omega),read_at _ (by omega),
    Nat.add_sub_cancel,show n+s-2*s=n-s by omega,show n+s-3*s=n-2*s by omega,
    c.f.head,d.f.a0,mul_one,plus] at v
  have w := d.f.hrow c.ht (lows c.g) eq (by omega) (show n+s<n-t+(n-t) by omega)
    (by omega) (by omega)
  rw [pay,read_at _ (show t≤n+s by omega),(c.g.right d.f.b.A) (n+s-t) (by omega)] at w
  have t3 := d.f.readMax (i:=n+s) (k:=3*t) c.hs c.f (by omega) (by omega)
  have bit := d.f.bh (n+s)
  rcases le.eq_or_lt with z|z
  · obtain ⟨b4,b3,b2⟩ := d.apex c z plus
    omega
  have b := d.f.subtotal c.hs c.f (by omega) z plus
  have t2 := d.f.readMax (i:=n+s) (k:=2*t) c.hs c.f (by omega) (by omega)
  omega

theorem distinguish (hs : First s V) (ht : First t W) (st : s<t) :
    ∃ k, 0<k ∧ k+2*t≤5*s ∧ V.coeff (s+k)≠W.coeff (t+k) ∧
      V.coeff (s+k)=U.coeff k ∧ Low (2*t+k+1) (R-U) ∧
      (∀ j, j<k → V.coeff (s+j)=W.coeff (t+j)) := by
  obtain ⟨n,c⟩ := cut (U:=U) (R:=R) hs ht st
  have z := d.arrives c
  obtain ⟨e,l⟩ := errSign ht d.h.raw.hu d.h.raw.hv d.h.raw.u z
  have b := (d.exactAt c).2.2.2
  have m := c.five
  let k := n-2*t
  have r : 2*t+k=n := by dsimp only [k];omega
  have earlier (j : ℕ) (h : j≤k) : V.coeff (s+j)=U.coeff j := by
    have f := c.f (2*s+j) (by omega)
    rw [errat (by omega),show 2*s+j-s=s+j by omega,show 2*s+j-2*s=j by omega,sub_eq_zero] at f
    exact f
  have up (j : ℕ) (h : j≤k) : R.coeff j=U.coeff j := by
    have f := b j (by omega)
    rwa [coeff_sub,sub_eq_zero] at f
  refine ⟨k,by omega,by omega,?_,earlier _ le_rfl,by rwa [r],?_⟩
  · rw [earlier _ le_rfl,←up _ le_rfl,show t+k=n-t by omega]
    dsimp only [k];omega
  intro j hj
  have f := c.g (2*t+j) (by omega)
  rw [errat (by omega),show 2*t+j-t=t+j by omega,show 2*t+j-2*t=j by omega,up _ hj.le,sub_eq_zero] at f
  exact (earlier _ hj.le).trans f.symm
end Bridge
end G105
#check G105.Bridge.arrives
#print axioms G105.Bridge.arrives
#check G105.Bridge.distinguish
#print axioms G105.Bridge.distinguish
