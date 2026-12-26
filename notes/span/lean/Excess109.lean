import Moment109
noncomputable section
open Polynomial Finset G103.Algebra G103.Poly G104 G107
namespace G109
variable {a : ℝ} {U V F G L T : ZP} {B : RP}
/-- Keep the actual second convolution attached to the row provider. -/
theorem excess (c : Input a U V B) (ha : G103.Root a)
    (hf : Bits F) (nf : F ≠ 0) (eq : act a U V * B=liftR F)
    (el : U=G*L) (et : V=G*T) (dt : T.natDegree ≤ L.natDegree)
    (big : 4≤V.support.card) (s : Split L T F)
    (band : Band U.support.card V.support.card) :
    ∃ i, 3*(1+a^2)<2*((liftR (G*reflect L.natDegree T)*B).coeff i) := by
  have aux : (liftR L+C a*liftR T)*(liftR G*B)=liftR F := by
    rw [←eq,el,et,G104.act];simp only [liftR,Polynomial.map_mul];ring
  have hn : N L T ≠ 0 := by
    intro z
    apply nf
    have z' := (congrArg₂ N s.u s.v).symm.trans z
    have eq0 : N (s.G*s.L) (s.G*s.T)=s.G^3*N s.L s.T := by unfold N; ring
    have h := (mul_eq_zero.mp (eq0.symm.trans z')).resolve_left (pow_ne_zero _ s.g0)
    rw [s.f,h,zero_mul]
  have w : Bits (G*reflect L.natDegree T) := by
    rw [mul_comm]
    exact flip_bits dt le_rfl (by rw [mul_comm,← et];exact c.hv)
  have goodAll (i : ℕ) : (s.ten i).Good a (decide (V.support.card≤3)) := by
    have y : (s.ten i).y a=(liftR V*B).coeff i := by
      rw [s.read_y ha aux hn,et];simp only [liftR,Polynomial.map_mul];ring_nf
    have wb : (s.ten i).w a=(liftR (G*reflect L.natDegree T)*B).coeff i := by
      rw [s.read_w ha aux hn];simp only [liftR,Polynomial.map_mul];ring_nf
    refine ⟨?_,s.row_h hf i,?_,?_,?_,?_⟩
    · rw [s.row_c];exact hf i
    · rw [y];exact pos_conv c.hv c.hb i
    · rw [y,s.row_c];exact dominates ha c.hu c.hb eq i
    · rw [wb];exact pos_conv w c.hb i
    · intro cap;have := of_decide_eq_true cap;omega
  have m := size_u c.u c.dv
  have v : (0:ℝ) ≤ V.support.card := Nat.cast_nonneg _
  have u : (0:ℝ) < U.support.card := by exact_mod_cast (by omega : 0 < U.support.card)
  have pos : (0:ℝ) < (((N U V).eval 1:ℤ):ℝ) := by
    rw [mass_eq c.hu c.hv]
    exact add_pos_of_pos_of_nonneg
      (add_pos_of_pos_of_nonneg (pow_pos u _) (mul_nonneg u.le (sq_nonneg _))) (pow_nonneg v _)
  have hp : 0 < Split.mass U V F := by
    apply div_pos _ pos
    rw [sum_bits hf]
    exact_mod_cast positive_card nf
  let arr : ArrayProof a U.support.card V.support.card ℕ :=
    ⟨_,s.ten,s.entry,s.base,_,hp,fun i _ => goodAll i,fun i _ => s.vec i,
    totals s c.hu c.hv el et dt pos.ne',s.gram⟩
  by_contra! bound
  apply reject ha band arr
  intro i _
  change 2*(s.ten i).w a ≤ _
  rw [s.read_w ha aux hn]
  convert bound i using 1
  simp only [liftR,Polynomial.map_mul]; ring_nf


end G109
#check G109.excess
#print axioms G109.excess
