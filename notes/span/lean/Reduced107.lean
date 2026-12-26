import Columns107
noncomputable section
open Polynomial Finset G103.Algebra G103.Poly G104
namespace G107
variable {a : ℝ} {U V F G L T E : ZP} {B : RP}

theorem reduced_rows (c : Input a U V B) (ha : G103.Root a)
    (hf : Bits F) (nf : F ≠ 0) (eq : act a U V * B=liftR F)
    (el : U=G*L) (et : V=G*T) (dt : T.natDegree ≤ L.natDegree)
    (big : 4≤V.support.card) (s : Split L T F) :
    Nonempty (ArrayProof a U.support.card V.support.card ℕ) := by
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
  exact ⟨⟨_,s.ten,s.entry,s.base,_,hp,fun i _ => goodAll i,fun i _ => s.vec i,
    totals s c.hu c.hv el et dt pos.ne',s.gram⟩⟩

theorem obstruction (c : Input a U V B) (deg : (minpoly ℚ a).natDegree=3)
    (slope : 4*V.support.card≤3*U.support.card)
    (hf : Bits F) (eq : act a U V * B=liftR F)
    (el : U=G*L) (et : V=G*T) (dt : T.natDegree ≤ L.natDegree)
    (ef : F=N L T*E) : reflect L.natDegree L ≠ L := by
  intro pal
  have nf : F≠0 := by
    intro h
    have z := congrArg (fun P : RP => P.coeff 0) eq
    simp only [h,liftR,Polynomial.map_zero,coeff_mul_zero,c.b,c.a0,coeff_zero] at z
    norm_num at z
  have root : G103.Root a := ⟨c.pos,ratio c deg⟩
  obtain ⟨t⟩ := reduced_rows c root hf nf eq el et dt (G106.four_or_more c deg) (reduced ef dt pal)
  exact high_slope root t (positive_card c.nv) slope
end G107
#check G107.obstruction
#print axioms G107.obstruction
