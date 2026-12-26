import Shape110
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit
namespace G110
variable {U V W : ZP} {p q n d i j S : ℕ}
structure Data (U V W : ZP) (p q n d i j S : ℕ) : Prop where
  cut : Cut p q U V U W n
  rel : 2*q≤3*p
  five : U.support.card≤5
  sym : U=reflect U.natDegree U
  flip : W=reflect U.natDegree V
  span : U.natDegree=p+q+S
  at_n : n=2*q+d
  small : 2*(n-2*p)<U.natDegree
  pos : 0<d
  di : d<i
  ij : i<j
  endpt : S=j+d
  form : Four V p i j S
  beta : (err q U W).coeff n=1
  alpha : (err p U V).coeff n=1 ∨ ((err p U V).coeff n=0 ∧ n<5*p)

theorem normalize (b : Bridge U V U W) (c : Cut p q U V U W n)
    (rel : 2*q≤3*p) (four : V.support.card=4) (five : U.support.card≤5) :
    ∃ d i j S, Data U V W p q n d i j S := by
  obtain ⟨hw,hu⟩ := reflectedFour b c.hs c.ht c.st four
  obtain ⟨e,sm,pos,hit,off,a⟩ := positive b c rel four five
  have l := c.st
  let d := n-2*q
  have nd : n=2*q+d := by dsimp [d];omega
  have eq (t : ℕ) (h : t<d) : V.coeff (p+t)=W.coeff (q+t) :=
    (before c.f (by omega)).trans (before c.g (by omega)).symm
  have v0 : V.coeff (p+d)=0 := (before c.f (by omega)).trans off
  have w1 : W.coeff (q+d)=1 := by rwa [show q+d=n-q by omega]
  have ld := half b c.hs c.ht hw (d:=d) (by omega) eq
  have deg := b.width c.ht
  let S := U.natDegree-p-q
  have span : U.natDegree=p+q+S := by dsimp [S];omega
  obtain ⟨i,j,l1,l2,l3,f⟩ := ofFour c.hs b.f.raw.hv four (show V.natDegree=p+S by omega)
  have h := turn f l1 l2 l3 hw span (by omega) (by omega) w1 v0 eq
  exact ⟨d,i,j,S,c,rel,five,hu,hw,span,nd,sm,by omega,h.2,l2,by omega,f,pos,a⟩

namespace Data
variable (h : Data U V W p q n d i j S)
include h
theorem back (b0 : Bridge U V U W) : Four W q d (S-i) S := by
  have span := h.span
  have a := h.di
  have b := h.ij
  have c := h.endpt
  intro t
  by_cases l : t≤U.natDegree
  · rw [h.flip,coeff_reflect,revAt_le l,h.form];omega
  have z := b0.rev.width h.cut.hs
  rw [coeff_eq_zero_of_natDegree_lt (by omega)]
  omega

theorem gap (b0 : Bridge U V U W) {k : ℕ} (l : 0<k) (lt : k<i) (lt' : 2*p+k<n) : U.coeff k=0 := by
  rw [←before h.cut.f lt']
  have e1 := h.endpt
  have m := h.form (p+k)
  have a := h.ij
  have e := h.pos
  have z := b0.f.raw.hv (p+k)
  omega
end Data
end G110
#print G110.Data
#check G110.normalize
#print axioms G110.normalize
