import WideEnd
import FourthPeripheral

noncomputable section
open Polynomial Green28 Green28R03 Green28R04 Green28R05 Green28R06

namespace Green28R09
variable {A B : Poly} {g p s q sr qr : ℕ}

/-- Only when both retained factors can have degree above four is the
    original window's fairness required. -/
theorem narrow_prefix (c : BandFrame A B g 4 p) (f : BandGeometry A B g 4 p s q)
    (pg : p<g) (qg : q<g) (front : 4<p → 4<q → Fair (cut (A*B) (·≤g+4))) :
    Binary (cut B (·≤q)) := by
  have budget := f.budget
  have pure (m : ℕ) (deg : p+q≤m) (la : m<g+p) (lb : m<g+q) :
      cut (A*B) (·≤m)=cut A (·≤p)*cut B (·≤q) := by
    apply cut_mul
    intro i j ai bj
    have al := f.aBand i ai
    have bl := f.bBand j bj
    omega
  by_cases big : 4<p ∧ 4<q
  · have eq := pure (g+4) budget (by omega) (by omega)
    have bits := eq ▸ cut_bin _ _ c.bf
    have mon := monic_prefix_factors _ _ _ _ c.ha c.hb c.a0 c.b0 c.ua c.ub bits
    exact (front big.1 big.2 _ _ mon.1 mon.2 (cut_nn _ _ c.ha) (cut_nn _ _ c.hb) eq.symm).2
  have eq := pure (p+q) le_rfl (by omega) (by omega)
  by_cases small : q≤4
  · exact Green28R08.rectangle_prefix c _ small eq
  have bits := eq ▸ cut_bin _ _ c.bf
  have mon := monic_prefix_factors _ _ _ _ c.ha c.hb c.a0 c.b0 c.ua c.ub bits
  have swap : Binary (cut B (·≤q)*cut A (·≤p)) := by rwa [mul_comm]
  have left := Green28R08.quartic_factor
    ⟨mon.2,mon.1,cut_nn _ _ c.hb,cut_nn _ _ c.ha,swap,by simp [c.b0],by simp [c.a0]⟩
    ((prefix_deg A p).trans (by omega))
  exact binary_cofactor _ _ mon.1 left (cut_nn _ _ c.hb) (cut_nn _ _ c.ha) swap

theorem fourth_narrow_ends (c : BandFrame A B g 4 p) (f : BandGeometry A B g 4 p s q)
    (v : BandGeometry A.reverse B.reverse g 4 p sr qr) (pg : p<g) (qg : q<g) (rg : qr<g)
    (ends : ∀ j, B.coeff j≠0 → j≤q ∨ B.natDegree-j≤qr)
    (front : Fair (cut (A*B) (·≤g+4))) (back : Fair (down (A*B) (4*g+4))) :
    Binary A ∧ Binary B := by
  have lo := narrow_prefix c f pg qg (fun _ _ => front)
  have hi := narrow_prefix c.reflected v pg rg (fun _ _ => c.reflected_prefix_fair back)
  suffices bb : Binary B from ⟨binary_cofactor A B c.mb bb c.ha c.hb c.bf,bb⟩
  intro j
  by_cases zero : B.coeff j=0
  · exact Or.inl zero
  rcases ends j zero with jl | jr
  · simpa only [coeff_cut,if_pos jl] using lo j
  simpa only [coeff_cut,if_pos jr,reflected_entry B (le_natDegree_of_ne_zero zero)] using hi (B.natDegree-j)

/-- Any failure with the two original fair windows requires a genuinely
    fractional central coefficient at g+u, with p+u+qr ≤ 4. -/
theorem fractional_central_necessary (c : BandFrame A B g 4 p) (f : BandGeometry A B g 4 p s q)
    (v : BandGeometry A.reverse B.reverse g 4 p sr qr) (hg : 5≤g)
    (front : Fair (cut (A*B) (·≤g+4))) (back : Fair (down (A*B) (4*g+4)))
    (fail : ¬(Binary A ∧ Binary B)) :
    p<g ∧ q<g ∧ qr<g ∧ ∃ u, q≤u ∧ p+u+qr≤4 ∧ ¬ Bit (B.coeff (g+u)) := by
  have pg : p<g := by
    by_contra! large
    exact fail (Green28R08.fourth_with_cover c hg large f.budget f.bBand)
  have qg : q<g := by
    by_contra! wide
    exact fail (fourth_wide_end c f hg wide)
  have rg : qr<g := by
    by_contra! wide
    have both := fourth_wide_end c.reflected v hg wide
    exact fail ⟨(bit_reflect A _).1 both.1,(bit_reflect B _).1 both.2⟩
  refine ⟨pg,qg,rg,?_⟩
  have neg : ¬∀ j, Bit (B.coeff j) := fun bb => fail ⟨binary_cofactor _ _ c.mb bb c.ha c.hb c.bf,bb⟩
  obtain ⟨j,frac⟩ := Classical.not_forall.mp neg
  have nz : B.coeff j≠0 := fun z => frac (Or.inl z)
  have bound := le_natDegree_of_ne_zero nz
  have lo := narrow_prefix c f pg qg (fun _ _ => front)
  have hi := narrow_prefix c.reflected v pg rg (fun _ _ => c.reflected_prefix_fair back)
  have jl : q<j := by
    by_contra! keep
    apply frac
    simpa only [coeff_cut,if_pos keep] using lo j
  have jr : qr<B.natDegree-j := by
    by_contra! keep
    apply frac
    simpa only [coeff_cut,if_pos keep,reflected_entry B bound] using hi (B.natDegree-j)
  have l := f.bBand j nz
  have r := v.bBand (B.natDegree-j) (fun z => nz ((reflected_entry B bound).symm.trans z))
  have db := c.db
  exact ⟨j-g,by omega,by omega,by rwa [show g+(j-g)=j by omega]⟩

end Green28R09
