import FourthPeripheral

noncomputable section
open Polynomial Green28 Green28R02 Green28R03 Green28R04

namespace Green28R08
variable {A B V W : Poly} {g : ℕ}

private theorem blocks_frame (hg : 5≤g) (dv : V.natDegree=2*g+4) (dw : W.natDegree=2*g+4)
    (bv : Binary V) (bw : Binary W) (v0 : V.coeff 0=1) (w0 : W.coeff 0=1)
    (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B)
    (eq : A*B=V+X^(3*g+4)*W) (short : B.natDegree≤g+4) :
    BandFrame A B g 4 (2*g+4-B.natDegree) ∧ cut (A*B) (·≤2*g+4)=V := by
  obtain ⟨bits,unit,degree,gap,low⟩ := separated_data V W (2*g+4) (2*g+4) (3*g+4)
    (by omega) dv dw bv bw v0 w0
  rw [← eq] at bits unit degree gap low
  rw [ma.natDegree_mul mb] at degree
  rw [mul_coeff_zero] at unit
  have units := one_pair (ha 0) (hb 0) (coeff_bound A B mb ha hb bits 0)
    (coeff_bound B A ma hb ha (by rwa [mul_comm B A]) 0) unit
  exact ⟨⟨ma,mb,ha,hb,bits,units.1,units.2,by omega,by omega,gap⟩,low⟩

/-- Direct block formulation of the actual-crossing theorem, with no local
    fairness inputs. The fall in short-factor degree is d-b ≥ g. -/
theorem fourth_crossing_blocks (hg : 5≤g) (dv : V.natDegree=2*g+4) (dw : W.natDegree=2*g+4)
    (bv : Binary V) (bw : Binary W) (v0 : V.coeff 0=1) (w0 : W.coeff 0=1)
    (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B)
    (eq : A*B=V+X^(3*g+4)*W) (short : B.natDegree≤g+4) (cross : BandCrossing A B g 4) :
    Binary A ∧ Binary B := by
  have c := (blocks_frame hg dv dw bv bw v0 w0 ma mb ha hb eq short).1
  exact fourth_large_deficit c cross hg (by omega)

/-- With one fair block, the degree bound on either named short factor also
    handles noncrossing. All coefficients are real. No window hypotheses. -/
theorem fourth_short_factor (hg : 5≤g) (dv : V.natDegree=2*g+4) (dw : W.natDegree=2*g+4)
    (bv : Binary V) (bw : Binary W) (v0 : V.coeff 0=1) (w0 : W.coeff 0=1)
    (one : Fair V ∨ Fair W) (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B)
    (eq : A*B=V+X^(3*g+4)*W) (short : B.natDegree≤g+4) : Binary A ∧ Binary B := by
  obtain ⟨c,low⟩ := blocks_frame hg dv dw bv bw v0 w0 ma mb ha hb eq short
  by_cases cross : BandCrossing A B g 4
  · exact fourth_large_deficit c cross hg (by omega)
  suffices bits : Binary B from ⟨binary_cofactor A B mb bits ha hb c.bf,bits⟩
  rcases one with fv | fw
  · exact c.closed cross (low.symm ▸ fv)
  have rv : V.reverse.natDegree=2*g+4 := (degree_reflect_unit V _ le_rfl v0).trans dv
  have rw' : W.reverse.natDegree=2*g+4 := (degree_reflect_unit W _ le_rfl w0).trans dw
  have mon (P : Poly) (bits : Binary P) (u : P.coeff 0=1) : P.Monic := by
    have nz : P≠0 := by intro z; simp [z] at u
    exact (bits _).resolve_left (by rw [coeff_natDegree]; exact leadingCoeff_ne_zero.mpr nz)
  have mirror : A.reverse*B.reverse=W.reverse+X^(3*g+4)*V.reverse := by
    rw [← reverse_mul_of_domain,eq,show 3*g+4=2*g+4+g by omega]
    exact reverse_blocks_gap _ _ _ _ _ (by omega) dv dw (mon W bw w0).ne_zero
  have revlow := (separated_data W.reverse V.reverse (2*g+4) (2*g+4) (3*g+4)
    (by omega) rw' rv ((bit_reflect W _).2 bw) ((bit_reflect V _).2 bv)
    (by simpa only [coeff_zero_reverse] using mon W bw w0)
    (by simpa only [coeff_zero_reverse] using mon V bv v0)).2.2.2.2
  rw [← mirror] at revlow
  apply (bit_reflect B _).1
  by_cases reverseCross : BandCrossing A.reverse B.reverse g 4
  · exact (fourth_large_deficit c.reflected reverseCross hg (by omega)).2
  exact c.reflected.closed reverseCross (revlow.symm ▸ (fairness_reversal W bw w0).2 fw)

end Green28R08
