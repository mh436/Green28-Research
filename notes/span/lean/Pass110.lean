import Half110
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit
namespace G110
variable {U V W : ZP} {p q n d i j : ℕ}
theorem before (h : Low n (err p U V)) (l : 2*p+i<n) :
    V.coeff (p+i)=U.coeff i := by
  have v := h (2*p+i) l
  rwa [errat (by omega),show 2*p+i-p=p+i by omega,show 2*p+i-2*p=i by omega,sub_eq_zero] at v

theorem positive (b : Bridge U V U W) (c : Cut p q U V U W n)
    (rel : 2*q≤3*p) (four : V.support.card=4) (five : U.support.card≤5) :
    2*q<n ∧ 2*(n-2*p)<U.natDegree ∧ (err q U W).coeff n=1 ∧
    W.coeff (n-q)=1 ∧ U.coeff (n-2*q)=0 ∧
    ((err p U V).coeff n=1 ∨ ((err p U V).coeff n=0 ∧ n<5*p)) := by
  obtain ⟨hw,hu⟩ := reflectedFour b c.hs c.ht c.st four
  have pq := c.st
  have l := b.arrives c
  obtain ⟨ll,bits⟩ := errSign c.ht b.h.raw.hu b.h.raw.hv b.h.raw.u l
  have ne : V.coeff (p+(n-2*q))≠W.coeff (q+(n-2*q)) := by
    rw [before c.f (by omega),show q+(n-2*q)=n-q by omega]
    omega
  have m := half b c.hs c.ht hw ne (fun j h =>
    (before c.f (by omega)).trans (before c.g (by omega)).symm)
  have small : 2*(n-2*p)<U.natDegree := by omega
  rcases bits with ⟨a,y,z⟩|⟨a,_,z⟩
  · exact ⟨ll,small,a,y,z,up b c a⟩
  have r := down b c a
  have l2 := errSign c.hs b.f.raw.hu b.f.raw.hv b.f.raw.u (show (err p U V).coeff n≠0 by omega)
  exact False.elim (sole hu five b.f.raw.u (by omega) (by omega) small z (by omega))
end G110
#check G110.positive
#print axioms G110.positive
