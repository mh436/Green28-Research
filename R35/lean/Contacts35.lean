import Secants35
import IntegerGap35

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R04 Green28R06 Green28R16 Green28R17
open Green28R21 Green28R27 Green28R29 Green28R30 Green28R32 FiniteDimensional
namespace Green28R35

variable {h i j l : ℕ} {v : ℚ} {δ b : ℝ}

theorem atMostTwo {S : Finset ℕ}
    (rule : ∀ i∈S, ∀ j∈S, ∀ k∈S, i<j → j<k → False) : S.card≤2 := by
  by_contra! many
  obtain ⟨x,y,z,hx,hy,hz,xy,xz,yz⟩ := two_lt_card_iff.mp many
  rcases lt_or_gt_of_ne xy with a|a
  · rcases lt_or_gt_of_ne yz with b|b
    · exact rule x hx y hy z hz a b
    rcases lt_or_gt_of_ne xz with c|c
    · exact rule x hx z hz y hy c b
    exact rule z hz x hx y hy c a
  rcases lt_or_gt_of_ne xz with b|b
  · exact rule y hy x hx z hz a b
  rcases lt_or_gt_of_ne yz with c|c
  · exact rule y hy z hz x hx c b
  exact rule z hz y hy x hx c a

theorem contactAfterBit (pos : 0 < |(v:ℝ)|) (ne : |(v:ℝ)|≠1)
    (pi : 0<i) (lt : i<j) (pl : 0<l)
    (bit : b=0 ∨ b=1) (exception : b+l*δ=1-b)
    (x : (v:ℝ)^i=b+i*δ) (y : (v:ℝ)^j=b+j*δ) : False := by
  have lp : (0:ℝ)<l := by exact_mod_cast pl
  have jp : (i:ℝ)<j := by exact_mod_cast lt
  rcases bit with e|e
  · subst b
    simp only [zero_add,sub_zero] at exception x y
    have d : δ=1/(l:ℝ) := (eq_div_iff lp.ne').mpr (by rw [mul_comm,exception])
    rw [d,←mul_div_assoc,mul_one] at x y
    have le := zeroHit pl pi x
    have cmp := pow_le_pow_of_le_one pos.le le lt.le
    rw [←abs_pow,←abs_pow,y,x,abs_of_pos (div_pos (by exact_mod_cast (show 0<j by omega) : (0:ℝ)<j) lp),
      abs_of_pos (div_pos (by exact_mod_cast pi : (0:ℝ)<i) lp)] at cmp
    exact (div_lt_div_of_pos_right jp lp).not_le cmp
  subst b
  apply oneHit pos ne pl (show 2≤j by omega)
  apply (eq_div_iff lp.ne').mpr
  rw [y]
  have d : (l:ℝ)*δ= -1 := by linarith only [exception]
  linear_combination (j:ℝ)*d

def useful (h : ℕ) (b δ v : ℝ) := (usable h b δ).filter fun (k : ℕ) => b+k*δ≠v^k

theorem usefulSize (h : ℕ) (pos : 0 < |(v:ℝ)|) (ne : |(v:ℝ)|≠1)
    (bit : b=0 ∨ b=1) (nz : δ≠0) : h≤(useful h b δ v).card+2 := by
  let S := usable h b δ \ useful h b δ v
  have hit (i) (hi : i∈S) : 0<i ∧ (v:ℝ)^i=b+i*δ := by
    obtain ⟨hu,hf⟩ := mem_sdiff.mp hi
    exact ⟨(mem_Icc.mp (mem_filter.mp hu).1).1,
      (not_ne_iff.mp (fun bad => hf (mem_filter.mpr ⟨hu,bad⟩))).symm⟩
  have sum : S.card+(useful h b δ v).card=(usable h b δ).card :=
    card_sdiff_add_card_eq_card (filter_subset _ _)
  by_cases full : levels h ⊆ usable h b δ
  · have small : S.card≤2 := by
      apply atMostTwo
      intro i hi j hj k hk ij jk
      exact noThreeHits pos ne bit (hit _ hi).1 ij jk (hit _ hi).2 (hit _ hj).2 (hit _ hk).2
    have le := card_le_card full
    rw [levels_card] at le
    omega
  obtain ⟨l,hl,out⟩ := not_subset.mp full
  have pl : 0<l := (mem_Icc.mp hl).1
  have d : b+l*δ≠b := by
    intro eq
    have p : (0:ℝ)<l := by exact_mod_cast pl
    exact mul_ne_zero p.ne' nz (add_left_cancel (eq.trans (add_zero b).symm))
  have ex : b+l*δ=1-b := by
    by_contra no
    apply out
    refine mem_filter.mpr ⟨hl,?_⟩
    rcases bit with e|e <;> rw [e] at d no ⊢
    · exact ⟨d,by simpa using no⟩
    exact ⟨by simpa using no,d⟩
  have small : S.card≤1 := by
    apply card_le_one.mpr
    intro i hi j hj
    rcases lt_trichotomy i j with a|a|a
    · exact (contactAfterBit pos ne (hit _ hi).1 a pl bit ex (hit _ hi).2 (hit _ hj).2).elim
    · exact a
    exact (contactAfterBit pos ne (hit _ hj).1 a pl bit ex (hit _ hj).2 (hit _ hi).2).elim
  have := usableSize h bit nz
  omega

end Green28R35
