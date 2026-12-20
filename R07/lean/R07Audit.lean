import Through24

open Polynomial Green28

#check Green28R07.pilot_seven_fifteen
#print Green28R02.FairThrough
#print Green28.Fair
#print Green28.Binary
#print Green28.Nonneg
#check Green28R07.fair_through_twenty_three
#check Green28R07.fair_through_twenty_four
#check Green28R07.fair_gap_45_66
#check Green28R07.gap_45_66_degree

example : ∀ F : Polynomial ℝ, (∀ i, F.coeff i=0 ∨ F.coeff i=1) → F.natDegree≤24 →
    ∀ A B : Polynomial ℝ, A.Monic → B.Monic →
      (∀ i, 0≤A.coeff i) → (∀ j, 0≤B.coeff j) → A*B=F →
      (∀ i, A.coeff i=0 ∨ A.coeff i=1) ∧ (∀ j, B.coeff j=0 ∨ B.coeff j=1) :=
  Green28R07.fair_through_twenty_four

#print axioms Green28R07.fair_through_twenty_three
#print axioms Green28R07.fair_through_twenty_four
#print axioms Green28R07.fair_gap_45_66
#print axioms Green28R07.gap_45_66_degree
