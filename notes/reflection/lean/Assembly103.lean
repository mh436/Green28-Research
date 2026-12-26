import Closed103
import Cap103
noncomputable section
open Polynomial Finset G103.Algebra
namespace G103.Poly
variable {a : ℝ} {U V F : ZP} {B : RP}

theorem mass_eq (hu : Bits U) (hv : Bits V) :
    (((N U V).eval 1:ℤ):ℝ)=
    (U.support.card:ℝ)^3+(U.support.card:ℝ)*(V.support.card:ℝ)^2+(V.support.card:ℝ)^3 := by
  simp only [N,eval_add,eval_mul,eval_pow,sum_bits hu,sum_bits hv]
  push_cast; rfl

theorem positive_card (n : F ≠ 0) : 0 < F.support.card := by
  rw [Finset.card_pos,Finset.nonempty_iff_ne_empty]
  exact fun h => n (support_eq_empty.mp h)

theorem size_u (u0 : U.coeff 0 = 1) (dv : V.natDegree < U.natDegree) : 2 ≤ U.support.card := by
  have z : U ≠ 0 := by intro h;rw [h,coeff_zero] at u0;contradiction
  have p : ({0,U.natDegree} : Finset ℕ) ⊆ U.support := by
    intro i hi
    simp only [mem_insert,mem_singleton] at hi
    rcases hi with rfl|rfl
    · exact mem_support_iff.mpr (by rw [u0];norm_num)
    · exact mem_support_iff.mpr (by rw [←leadingCoeff,Ne,leadingCoeff_eq_zero];exact z)
  have le := Finset.card_le_card p
  rw [card_pair (by omega)] at le
  exact le

theorem dominates (ha : Root a) (hu : Bits U) (bb : ∀ i, 0 ≤ B.coeff i)
    (eq : (liftR U+C a*liftR V)*B=liftR F) (i : ℕ) :
    (liftR V*B).coeff i ≤ (1+a^2)*(F.coeff i:ℝ) := by
  have t : (1+a^2)*a = 1 := by linarith only [ha.cubic]
  rw [←lift_coeff F,←eq,add_mul (liftR U),mul_assoc (C a),coeff_add,coeff_C_mul,mul_add,←mul_assoc,t,one_mul]
  exact le_add_of_nonneg_left
    (mul_nonneg (add_nonneg zero_le_one (sq_nonneg _)) (pos_conv hu bb i))

theorem good (ha : Root a) (hu : Bits U) (hv : Bits V)
    (dv : V.natDegree < U.natDegree) (hf : Bits F)
    (bb : ∀ i, 0 ≤ B.coeff i) (eq : (liftR U+C a*liftR V)*B=liftR F)
    (hn : N U V ≠ 0) (s : Split U V F) (i : ℕ) :
    (s.ten i).Good a (decide (V.support.card ≤ 3)) := by
  have w : Bits (reflect U.natDegree V) := by intro n;rw [coeff_reflect];apply hv
  refine ⟨?_,s.row_h hf i,?_,?_,?_,?_⟩
  · rw [s.row_c];exact hf i
  · rw [s.read_y ha eq hn];exact pos_conv hv bb i
  · rw [s.read_y ha eq hn,s.row_c];exact dominates ha hu bb eq i
  · rw [s.read_w ha eq hn];exact pos_conv w bb i
  · intro cap
    rw [s.read_w ha eq hn]
    have b : 0 ≤ 1+a^2 := add_nonneg zero_le_one (sq_nonneg _)
    apply flipped_cap hv dv.le (of_decide_eq_true cap) bb b _ i
    intro j
    apply (dominates ha hu bb eq j).trans
    rcases hf j with e|e <;> simp [e,b]

theorem array (ha : Root a) (hu : Bits U) (hv : Bits V) (u0 : U.coeff 0=1)
    (pal : reflect U.natDegree U=U) (dv : V.natDegree < U.natDegree)
    (hf : Bits F) (nf : F ≠ 0) (bb : ∀ i, 0 ≤ B.coeff i)
    (eq : (liftR U+C a*liftR V)*B=liftR F) :
    Nonempty (ArrayProof a U.support.card V.support.card ℕ) := by
  obtain ⟨s⟩ := split_exists ha hu u0 pal dv eq
  have m := size_u u0 dv
  have v : (0:ℝ) ≤ V.support.card := Nat.cast_nonneg _
  have u : (0:ℝ) < U.support.card := by exact_mod_cast (by omega : 0 < U.support.card)
  have d : (0:ℝ) < (((N U V).eval 1:ℤ):ℝ) := by
    rw [mass_eq hu hv]
    exact add_pos_of_pos_of_nonneg
      (add_pos_of_pos_of_nonneg (pow_pos u _) (mul_nonneg u.le (sq_nonneg _))) (pow_nonneg v _)
  have hn : N U V ≠ 0 := by intro z;rw [z,eval_zero,Int.cast_zero] at d;exact lt_irrefl _ d
  have hp : 0 < Split.mass U V F := by
    apply div_pos _ d
    rw [sum_bits hf]
    exact_mod_cast positive_card nf
  exact ⟨⟨_,s.ten,s.entry,s.base,_,hp,
    fun i _ => good ha hu hv dv hf bb eq hn s i,fun i _ => s.vec i,
    s.sum_cols hu hv dv d.ne',s.gram⟩⟩
end G103.Poly
