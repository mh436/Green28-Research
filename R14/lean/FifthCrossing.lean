import ContactShort

noncomputable section
open Polynomial Green28 Green28R03 Green28R04 Green28R05 Green28R09 Green28R13
namespace Green28R14
variable {A B : Poly} {g p q r s sr t v : Nat}

/-- Only the forward window is used to read the low short prefix. -/
theorem narrow_front (e : Layout A B g p q r s t v) (front : Fair (cut (A*B) (·≤g+5))) :
    Binary (pref B q) := by
  by_cases small : p≤4 ∨ q≤4
  · exact e.short_prefix small
  have loc := e.positions
  have sz := e.sizes
  have db := e.frame.db
  by_cases low : p+r=5
  · have p5 : p=5 := by omega
    have r0 : r=0 := by omega
    subst p r
    exact cut_bin _ _ (long_contact e).2
  by_cases high : p+r=g
  · have q5 : q=5 := by omega
    subst q
    by_cases empty : B.coeff v=0
    · exact short_empty_contact e high empty front
    · exact cut_bin _ _ (short_occupied_contact e high empty).2.2
  exact fair_read e.frame (e.pure (g+5) (by omega) (by omega) (Or.inl (by omega))) front

/-- The two actual widths are taken in their respective orientations. -/
theorem fifth_narrow (c : BandFrame A B g 5 p) (f : BandGeometry A B g 5 p s q)
    (b : BandGeometry A.reverse B.reverse g 5 p sr r) (hg : 6≤g) (pg : p<g) (qg : q<g) (rg : r<g)
    (ends : ∀ j, B.coeff j≠0 → j≤q ∨ B.natDegree-j≤r)
    (front : Fair (cut (A*B) (·≤g+5))) (back : Fair (down (A*B) (4*g+5))) :
    Binary A ∧ Binary B := by
  have lo := narrow_front (narrow_layout c f b hg pg qg rg ends) front
  have rr : BandGeometry A.reverse.reverse B.reverse.reverse g 5 p s q := by
    rwa [reverse_invol A c.a0,reverse_invol B c.b0]
  have rd : B.reverse.natDegree=B.natDegree := degree_reflect_unit B _ le_rfl c.b0
  have re (j : Nat) (nz : B.reverse.coeff j≠0) : j≤r ∨ B.reverse.natDegree-j≤q := by
    have bound := le_natDegree_of_ne_zero nz
    rw [coeff_reverse,revAt_le (by omega)] at nz
    have := ends _ nz
    omega
  have hi := narrow_front (narrow_layout c.reflected b rr hg pg rg qg re) (c.reflected_prefix_fair back)
  suffices bb : Binary B from ⟨binary_cofactor A B c.mb bb c.ha c.hb c.bf,bb⟩
  intro j
  by_cases zero : B.coeff j=0
  · exact Or.inl zero
  rcases ends j zero with jl | jr
  · simpa only [pref,coeff_cut,if_pos jl] using lo j
  · simpa only [pref,coeff_cut,if_pos jr,reflected_entry B (le_natDegree_of_ne_zero zero)] using hi (B.natDegree-j)

/-- All fifth-layer actual crossings with g >= 6; only the original windows
are assumed fair. -/
theorem fifth_crossing (c : BandFrame A B g 5 p) (cross : BandCrossing A B g 5)
    (hg : 6≤g) (front : Fair (cut (A*B) (·≤g+5))) (back : Fair (down (A*B) (4*g+5))) :
    Binary A ∧ Binary B := by
  by_contra fail
  obtain ⟨s,q,f⟩ := c.bands cross
  obtain ⟨sr,r,b⟩ := c.reflected.bands (c.reflected_crossing cross)
  have h := fifth_remaining c cross hg fail
  rw [geometry_width f (by omega),geometry_width b (by omega)] at h
  exact fail (fifth_narrow c f b hg h.1 h.2.1 h.2.2.1 h.2.2.2 front back)

end Green28R14
