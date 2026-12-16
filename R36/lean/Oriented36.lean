import Mass36
import Half36

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R04 Green28R06 Green28R16 Green28R17
open Green28R21 Green28R27 Green28R29 Green28R30 Green28R32 Green28R35 FiniteDimensional
namespace Green28R36

variable {A B g U V S P : Poly} {h p t d : ℕ} {φ : Form}

theorem Jump.three (j : Jump S h p) (hh : 2≤h) (low : S.natDegree<h)
    (s0 : S.coeff 0=1) (mon : S.Monic) (test : 0<S.eval 1 ∧ 0<S.eval (-(1/2:ℝ))) :
    3≤S.natDegree := by
  have two := j.two hh s0 mon
  by_contra! lt
  have d : S.natDegree=2 := by omega
  have pos : (3:ℝ)≤h := by exact_mod_cast (show 3≤h by omega)
  have hi (i : ℕ) (le : 2≤i) : S.coeff i=0 ∨ S.coeff i=1 := by
    rcases le.eq_or_lt with e|e
    · rw [←e,←d,mon.coeff_natDegree];exact Or.inr rfl
    exact Or.inl (coeff_eq_zero_of_natDegree_lt (by omega))
  rcases j with ⟨i,ip,big⟩|⟨r,rp,pr,_,sep⟩
  · rcases (show 1≤i from ip).eq_or_lt with eq|up
    · have range := quadraticRange s0 mon d test
      rw [←eq] at big
      rcases big with b|b <;> linarith [range.1,range.2]
    rcases hi i up with e|e <;> rcases big with b|b <;> linarith
  rw [coeff_eq_zero_of_natDegree_lt (show S.natDegree<p+r by omega),sub_zero] at sep
  rcases hi p (by omega) with e|e <;> rw [e] at sep <;> norm_num at sep <;> linarith

structure Obstruction (B S : Poly) (h d : ℕ) : Prop where
  div : S ∣ B
  mon : S.Monic
  one : S.coeff 0=1
  integral : IntegerPoly S
  degree : S.natDegree=d
  nonbit : ¬Binary S
  lower : 3≤d
  size : (h:ℝ)+2≤mass S

theorem oriented (s : Split A B U V p t h d φ g P S)
    (H : Normalized A B) (L : Ends A U V p t)
    (degree : finrank ℚ (coeffField A)=h+1) (top : Top (A.coeff p) h φ)
    (hh : 2≤h) (low : d<h) (orient : t<p) : Obstruction B S h d := by
  have div := s.factorB H L degree top
  have one := s.s0
  have mon := (s.leading H L).2.2.2.1
  have si := s.integer H L degree top
  have test := divTest H.bits (by rw [mul_coeff_zero,H.a0,H.b0,one_mul])
    (dvd_mul_of_dvd_right div A) one
  have jump := forceJump s H L degree top (by omega) orient
  have lim := s.ds
  have three := jump.three hh (by omega) one mon test
  exact ⟨div,mon,one,si,lim,jump.notBinary hh,by omega,jump.weight hh (by omega) one mon si test.1⟩

end Green28R36
