import Prepare40
import Narrow40

noncomputable section
open Polynomial Green28 Green28R29 Green28R34 Green28R38 Green28R39
namespace Green28R40

variable {a : ℝ} {A B : Poly} {t : Row}

theorem Book.second (b : Book t) :
    Low b.b.R (2*b.p) ∧ (b.L (2*b.p)).r=1 := by
  have v : b.b.V.coeff b.p=1 := by rw [b.v,b.first];rfl
  have y : b.b.T.coeff b.p=1 := by simp [b.tail,b.first,T,touch]
  obtain ⟨lo,x⟩ := transmit b.b.u b.b.r b.quiet b.low
  rw [v,y,one_mul,b.r] at x
  rw [two_mul]
  exact ⟨lo,x⟩

/-- Only one remaining coordinate pair besides (1,0) and the pair at 2p.
    Its quadratic coordinate is neither zero nor one. -/
structure Shape (u : Input a A B) where
  s : ℕ
  later : 2*u.b.p<s
  before : ∀ i<s, digit (u.b.L i).r
  second : (u.b.L (2*u.b.p)).r=1
  exceptional : ¬digit (u.b.L s).r
  palette : ∀ i, label (u.b.L i)=(0,0) ∨ label (u.b.L i)=(1,0) ∨
    label (u.b.L i)=label (u.b.L (2*u.b.p)) ∨ label (u.b.L i)=label (u.b.L s)
  linear : ¬digit (u.b.L (2*u.b.p)).q ∨ ¬digit (u.b.L s).q

theorem Input.shape (u : Input a A B) : Nonempty (Shape u) := by
  classical
  have ex := u.b.wide ⟨u.low,u.bound⟩ u.stop u.small u.out
  let s := Nat.find ex
  have ne : ¬digit (u.b.L s).r := Nat.find_spec ex
  have early (i : ℕ) (hi : i<s) : digit (u.b.L i).r := by
    by_contra h
    exact (not_le.mpr hi) (Nat.find_min' ex h)
  obtain ⟨lo,two⟩ := u.b.second
  have later : 2*u.b.p<s := by
    rcases lt_trichotomy s (2*u.b.p) with e|e|e
    · exact (ne (.inl ((u.b.r s).symm.trans (lo s e)))).elim
    · exact (ne (.inr (e.symm ▸ two))).elim
    exact e
  have classes (i : ℕ) : label (u.b.L i)=(0,0) ∨ label (u.b.L i)=(1,0) ∨
      label (u.b.L i)=label (u.b.L (2*u.b.p)) ∨ label (u.b.L i)=label (u.b.L s) := by
    have h : label (u.b.L u.b.p)=(1,0) := by rw [u.b.first];rfl
    by_cases hit : label (u.b.L i)=(0,0)
    · exact .inl hit
    have tmp := u.small u.b.p (2*u.b.p) s i (by rw [h];decide)
      (by simp [label,two]) (fun e => ne (.inl (congrArg Prod.snd e))) hit
      (by rw [h];simp [label,two])
      (by rw [h]; intro e;exact ne (.inl (congrArg Prod.snd e.symm)))
      (fun e => ne (.inr ((congrArg Prod.snd e.symm).trans two)))
    rw [h] at tmp
    exact .inr tmp
  refine ⟨⟨s,later,early,two,ne,classes,?_⟩⟩
  obtain ⟨i,hi⟩ := u.out
  have e := classes i
  simp only [label,Prod.mk.injEq] at e
  unfold digit at hi ⊢
  omega

def QuadraticBit (a x : ℝ) : Prop :=
  ∃ w q r : ℤ, digit r ∧ x=(w:ℝ)-a*q+a^2*r

/-- The third value requires a quadratic coordinate outside {0,1}. -/
theorem quadratic_escape (pos : 0<a) (lt : a<1)
    (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B)
    (bits : Binary (A*B)) (left : ∀ j, LeftSet a (A.coeff j))
    (few : (strictValues B).card≤3) (bad : ¬ (Binary A ∧ Binary B)) :
    ∃ u : Input a A B, ∃ g : Shape u, ¬ QuadraticBit a (B.coeff (g.s+B.natTrailingDegree)) := by
  obtain ⟨u⟩ := prepare pos lt ma mb ha hb bits left few bad
  obtain ⟨g⟩ := u.shape
  refine ⟨u,g,?_⟩
  rintro ⟨w,q,r,h,e⟩
  have eq : WeightB a (u.b.L g.s)=WeightB a ⟨0,0,w,q,r⟩ := (u.right g.s).symm.trans e
  have x : (u.b.L g.s).r=r := (coordinate_unique u.ind eq).2.1
  exact g.exceptional (x.symm ▸ h)

theorem binary_quadratic_bit (pos : 0<a) (lt : a<1)
    (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B)
    (bits : Binary (A*B)) (left : ∀ j, LeftSet a (A.coeff j))
    (few : (strictValues B).card≤3) (right : ∀ j, QuadraticBit a (B.coeff j)) :
    Binary A ∧ Binary B := by
  by_contra bad
  obtain ⟨_,_,no⟩ := quadratic_escape pos lt ma mb ha hb bits left few bad
  exact no (right _)

end Green28R40
