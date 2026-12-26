import Lead112R
import Normalize110
noncomputable section
open Polynomial Finset G103.Poly G104 G105 G108 G109Audit G110
namespace G112Audit
variable {U V W : ZP} {p q n r s t d e i j k S y z : ℕ}

theorem initial_choice (b : Bridge U V U W) (hs : First p V) (ht : First q W)
    (st : p<q) (bnd : 0<i) (openv : ∀ j, 0<j → j<i → V.coeff (p+j)=0) :
    i≤3*p ∧ ∀ j, 0<j → j<i → U.coeff j=0 := by
  let bad (t : ℕ) := t=5*p ∨ (err p U V).coeff t≠0
  have ex : ∃ t, bad t := ⟨5*p,.inl rfl⟩
  let y := Nat.find ex
  have stop : y=5*p ∨ (err p U V).coeff y≠0 := Nat.find_spec ex
  have cap : y≤5*p := Nat.find_min' ex (show bad (5*p) from .inl rfl)
  have low : Low y (err p U V) := by
    intro t lt
    exact not_ne_iff.mp (fun ne => Nat.find_min ex lt (.inr ne))
  have sp := hs.pos
  have early : 2*p+i≤y := by
    by_contra! small
    have no (z : ℕ) (pos : 0<z) (lt : 2*q+z≤y) : U.coeff z=0 := by
      rw [←G110.before low (by omega),openv z pos (by omega)]
    have positive := out_before b hs ht st low cap no stop
    obtain ⟨more,sign⟩ := errSign hs b.f.raw.hu b.f.raw.hv b.f.raw.u
      (positive.trans_ne one_ne_zero)
    have item := openv (y-2*p) (by omega) (by omega)
    rw [show p+(y-2*p)=y-p by omega] at item
    omega
  refine ⟨by omega,?_⟩
  intro t pt ti
  rw [←G110.before low (by omega),openv t pt ti]

theorem first_longer (b : Bridge U V U W) (h : Data U V W p q n d i j S) :
    i≤3*p ∧ ∀ t, 0<t → t<i → U.coeff t=0 := by
  have di := h.di
  have ij := h.ij
  have endpt := h.endpt
  refine initial_choice (i:=i) b h.cut.hs h.cut.ht h.cut.st (by omega)
    ?_
  intro z pos lo
  have hv := b.f.raw.hv (p+z)
  have f := h.form (p+z)
  omega

theorem next_upper (b : Bridge U V U W) (h : Data U V W p q n d i j S) :
    n-2*p≤j ∧ 2*(n-2*p+(q-p))<U.natDegree := by
  have v := h.span
  have w := h.endpt
  have x := h.at_n
  have l := h.di
  have h1 := h.ij
  have l1 := h.rel
  have hh := h.small
  have st := h.cut.st
  have m : n-2*p≤j := by
    by_contra! small
    have a := G110.before h.cut.f (i:=i) (by omega)
    have z := G110.before h.cut.f (i:=j) (by omega)
    exact G110.sole h.sym h.five b.f.raw.u (show 0<i by omega) h1 (by omega)
      (a.symm.trans ((h.form _).mpr (by omega))) (z.symm.trans ((h.form _).mpr (by omega)))
  exact ⟨m,by omega⟩
end G112Audit
#check G112Audit.initial_choice
#print axioms G112Audit.initial_choice
#check G112Audit.first_longer
#print axioms G112Audit.first_longer
#check G112Audit.next_upper
#print axioms G112Audit.next_upper
