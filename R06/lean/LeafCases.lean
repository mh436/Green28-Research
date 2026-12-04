import RealEncoding

noncomputable section
open Polynomial Green28 Green28R03

namespace Green28R06

theorem diagonal_coeff (A B : Poly) (h : Nat) :
    (A*B).coeff h=∑ i ∈ Finset.range (h+1), A.coeff i * B.coeff (h-i) := by
  rw [coeff_mul, Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk]

theorem leaf07x13_0 {A B : Poly} (c : Normalized A B)
    (_da : A.natDegree=7) (_db : B.natDegree=13) :
    ¬(Matches A [.one,.zero,.zero,.zero,.frac,.zero,.frac,.one] ∧ Matches B [.one,.zero,.one,.zero,.frac,.zero,.zero,.zero,.frac,.zero,.frac,.frac,.frac,.one]) := by
  rintro ⟨wa,wb⟩
  have tB6 : B.coeff 6=0 := wb (6,.zero) (by decide)
  have tA1 : A.coeff 1=0 := wa (1,.zero) (by decide)
  have tA2 : A.coeff 2=0 := wa (2,.zero) (by decide)
  have tA3 : A.coeff 3=0 := wa (3,.zero) (by decide)
  have tB2 : B.coeff 2=1 := wb (2,.one) (by decide)
  have tA5 : A.coeff 5=0 := wa (5,.zero) (by decide)
  have tB0 : B.coeff 0=1 := wb (0,.one) (by decide)
  have tB14 : B.coeff 14=0 := coeff_eq_zero_of_natDegree_lt (by omega)
  have tB7 : B.coeff 7=0 := wb (7,.zero) (by decide)
  have tA8 : A.coeff 8=0 := coeff_eq_zero_of_natDegree_lt (by omega)
  have tA9 : A.coeff 9=0 := coeff_eq_zero_of_natDegree_lt (by omega)
  have tA10 : A.coeff 10=0 := coeff_eq_zero_of_natDegree_lt (by omega)
  have tA11 : A.coeff 11=0 := coeff_eq_zero_of_natDegree_lt (by omega)
  have tA12 : A.coeff 12=0 := coeff_eq_zero_of_natDegree_lt (by omega)
  have tA13 : A.coeff 13=0 := coeff_eq_zero_of_natDegree_lt (by omega)
  have tA14 : A.coeff 14=0 := coeff_eq_zero_of_natDegree_lt (by omega)
  have tA4 : A.coeff 4≠0 ∧ A.coeff 4≠1 := wa (4,.frac) (by decide)
  have tA6 : A.coeff 6≠0 ∧ A.coeff 6≠1 := wa (6,.frac) (by decide)
  have tB10 : B.coeff 10≠0 ∧ B.coeff 10≠1 := wb (10,.frac) (by decide)
  have tB8 : B.coeff 8≠0 ∧ B.coeff 8≠1 := wb (8,.frac) (by decide)
  have diagonal6 : (A*B).coeff 6=A.coeff 4+A.coeff 6 := by
    rw [diagonal_coeff]
    norm_num [Finset.sum_range_succ, mul_comm, add_comm, tB6,tA1,tA2,tA3,tB2,tA5,tB0]
  have diagonal14 : (A*B).coeff 14=A.coeff 4*B.coeff 10+B.coeff 8*A.coeff 6 := by
    rw [diagonal_coeff]
    norm_num [Finset.sum_range_succ, mul_comm, add_comm, tB14,tA1,tA2,tA3,tA5,tB7,tA8,tA9,tA10,tA11,tA12,tA13,tA14]
  have bound := bound_of_bit (c.bits 6)
  rw [diagonal6] at bound
  have positive : 0 < A.coeff 4*B.coeff 10+B.coeff 8*A.coeff 6 := add_pos (mul_pos (lt_of_le_of_ne (c.ha 4) (Ne.symm tA4.1)) (lt_of_le_of_ne (c.hb 10) (Ne.symm tB10.1))) (mul_pos (lt_of_le_of_ne (c.hb 8) (Ne.symm tB8.1)) (lt_of_le_of_ne (c.ha 6) (Ne.symm tA6.1)))
  have bit := c.bits 14
  rw [diagonal14] at bit
  exact Green28R05.leaf_contraction (lt_of_le_of_ne (c.ha 4) (Ne.symm tA4.1)) (lt_of_le_of_ne (c.ha 6) (Ne.symm tA6.1)) (lt_of_le_of_ne (c.ub 8) tB8.2) (lt_of_le_of_ne (c.ub 10) tB10.2)
    bound (bit.resolve_left (ne_of_gt positive))

theorem leaf07x13_1 {A B : Poly} (c : Normalized A B)
    (_da : A.natDegree=7) (_db : B.natDegree=13) :
    ¬(Matches A [.one,.zero,.zero,.frac,.zero,.frac,.frac,.one] ∧ Matches B [.one,.zero,.zero,.frac,.zero,.frac,.zero,.zero,.zero,.frac,.zero,.frac,.frac,.one]) := by
  rintro ⟨wa,wb⟩
  have tA0 : A.coeff 0=1 := wa (0,.one) (by decide)
  have tA1 : A.coeff 1=0 := wa (1,.zero) (by decide)
  have tA2 : A.coeff 2=0 := wa (2,.zero) (by decide)
  have tB0 : B.coeff 0=1 := wb (0,.one) (by decide)
  have tB8 : B.coeff 8=0 := wb (8,.zero) (by decide)
  have tA4 : A.coeff 4=0 := wa (4,.zero) (by decide)
  have tB2 : B.coeff 2=0 := wb (2,.zero) (by decide)
  have tB1 : B.coeff 1=0 := wb (1,.zero) (by decide)
  have tA8 : A.coeff 8=0 := coeff_eq_zero_of_natDegree_lt (by omega)
  have tB3 : B.coeff 3≠0 ∧ B.coeff 3≠1 := wb (3,.frac) (by decide)
  have tA3 : A.coeff 3≠0 ∧ A.coeff 3≠1 := wa (3,.frac) (by decide)
  have tA5 : A.coeff 5≠0 ∧ A.coeff 5≠1 := wa (5,.frac) (by decide)
  have tB5 : B.coeff 5≠0 ∧ B.coeff 5≠1 := wb (5,.frac) (by decide)
  have diagonal3 : (A*B).coeff 3=B.coeff 3+A.coeff 3 := by
    rw [diagonal_coeff]
    norm_num [Finset.sum_range_succ, mul_comm, add_comm, tA0,tA1,tA2,tB0]
  have diagonal8 : (A*B).coeff 8=B.coeff 3*A.coeff 5+B.coeff 5*A.coeff 3 := by
    rw [diagonal_coeff]
    norm_num [Finset.sum_range_succ, mul_comm, add_comm, tB8,tA1,tA2,tA4,tB2,tB1,tA8]
  have bound := bound_of_bit (c.bits 3)
  rw [diagonal3] at bound
  have positive : 0 < B.coeff 3*A.coeff 5+B.coeff 5*A.coeff 3 := add_pos (mul_pos (lt_of_le_of_ne (c.hb 3) (Ne.symm tB3.1)) (lt_of_le_of_ne (c.ha 5) (Ne.symm tA5.1))) (mul_pos (lt_of_le_of_ne (c.hb 5) (Ne.symm tB5.1)) (lt_of_le_of_ne (c.ha 3) (Ne.symm tA3.1)))
  have bit := c.bits 8
  rw [diagonal8] at bit
  exact Green28R05.leaf_contraction (lt_of_le_of_ne (c.hb 3) (Ne.symm tB3.1)) (lt_of_le_of_ne (c.ha 3) (Ne.symm tA3.1)) (lt_of_le_of_ne (c.ub 5) tB5.2) (lt_of_le_of_ne (c.ua 5) tA5.2)
    bound (bit.resolve_left (ne_of_gt positive))

theorem leaf07x13_2 {A B : Poly} (c : Normalized A B)
    (_da : A.natDegree=7) (_db : B.natDegree=13) :
    ¬(Matches A [.one,.frac,.zero,.frac,.zero,.zero,.zero,.one] ∧ Matches B [.one,.frac,.frac,.frac,.zero,.frac,.zero,.zero,.zero,.frac,.zero,.one,.zero,.one]) := by
  rintro ⟨wa,wb⟩
  have tA0 : A.coeff 0=1 := wa (0,.one) (by decide)
  have tB0 : B.coeff 0=1 := wb (0,.one) (by decide)
  have tB4 : B.coeff 4=0 := wb (4,.zero) (by decide)
  have tA2 : A.coeff 2=0 := wa (2,.zero) (by decide)
  have tA4 : A.coeff 4=0 := wa (4,.zero) (by decide)
  have tB1 : B.coeff 1≠0 ∧ B.coeff 1≠1 := wb (1,.frac) (by decide)
  have tA1 : A.coeff 1≠0 ∧ A.coeff 1≠1 := wa (1,.frac) (by decide)
  have tA3 : A.coeff 3≠0 ∧ A.coeff 3≠1 := wa (3,.frac) (by decide)
  have tB3 : B.coeff 3≠0 ∧ B.coeff 3≠1 := wb (3,.frac) (by decide)
  have diagonal1 : (A*B).coeff 1=B.coeff 1+A.coeff 1 := by
    rw [diagonal_coeff]
    norm_num [Finset.sum_range_succ, mul_comm, add_comm, tA0,tB0]
  have diagonal4 : (A*B).coeff 4=B.coeff 1*A.coeff 3+B.coeff 3*A.coeff 1 := by
    rw [diagonal_coeff]
    norm_num [Finset.sum_range_succ, mul_comm, add_comm, tB4,tA2,tA4]
  have bound := bound_of_bit (c.bits 1)
  rw [diagonal1] at bound
  have positive : 0 < B.coeff 1*A.coeff 3+B.coeff 3*A.coeff 1 := add_pos (mul_pos (lt_of_le_of_ne (c.hb 1) (Ne.symm tB1.1)) (lt_of_le_of_ne (c.ha 3) (Ne.symm tA3.1))) (mul_pos (lt_of_le_of_ne (c.hb 3) (Ne.symm tB3.1)) (lt_of_le_of_ne (c.ha 1) (Ne.symm tA1.1)))
  have bit := c.bits 4
  rw [diagonal4] at bit
  exact Green28R05.leaf_contraction (lt_of_le_of_ne (c.hb 1) (Ne.symm tB1.1)) (lt_of_le_of_ne (c.ha 1) (Ne.symm tA1.1)) (lt_of_le_of_ne (c.ub 3) tB3.2) (lt_of_le_of_ne (c.ua 3) tA3.2)
    bound (bit.resolve_left (ne_of_gt positive))

theorem leaf07x13_3 {A B : Poly} (c : Normalized A B)
    (_da : A.natDegree=7) (_db : B.natDegree=13) :
    ¬(Matches A [.one,.frac,.frac,.zero,.frac,.zero,.zero,.one] ∧ Matches B [.one,.frac,.frac,.zero,.frac,.zero,.zero,.zero,.frac,.zero,.frac,.zero,.zero,.one]) := by
  rintro ⟨wa,wb⟩
  have tA0 : A.coeff 0=1 := wa (0,.one) (by decide)
  have tB0 : B.coeff 0=1 := wb (0,.one) (by decide)
  have tB3 : B.coeff 3=0 := wb (3,.zero) (by decide)
  have tA3 : A.coeff 3=0 := wa (3,.zero) (by decide)
  have tB1 : B.coeff 1≠0 ∧ B.coeff 1≠1 := wb (1,.frac) (by decide)
  have tA1 : A.coeff 1≠0 ∧ A.coeff 1≠1 := wa (1,.frac) (by decide)
  have tA2 : A.coeff 2≠0 ∧ A.coeff 2≠1 := wa (2,.frac) (by decide)
  have tB2 : B.coeff 2≠0 ∧ B.coeff 2≠1 := wb (2,.frac) (by decide)
  have diagonal1 : (A*B).coeff 1=B.coeff 1+A.coeff 1 := by
    rw [diagonal_coeff]
    norm_num [Finset.sum_range_succ, mul_comm, add_comm, tA0,tB0]
  have diagonal3 : (A*B).coeff 3=B.coeff 1*A.coeff 2+B.coeff 2*A.coeff 1 := by
    rw [diagonal_coeff]
    norm_num [Finset.sum_range_succ, mul_comm, add_comm, tB3,tA3]
  have bound := bound_of_bit (c.bits 1)
  rw [diagonal1] at bound
  have positive : 0 < B.coeff 1*A.coeff 2+B.coeff 2*A.coeff 1 := add_pos (mul_pos (lt_of_le_of_ne (c.hb 1) (Ne.symm tB1.1)) (lt_of_le_of_ne (c.ha 2) (Ne.symm tA2.1))) (mul_pos (lt_of_le_of_ne (c.hb 2) (Ne.symm tB2.1)) (lt_of_le_of_ne (c.ha 1) (Ne.symm tA1.1)))
  have bit := c.bits 3
  rw [diagonal3] at bit
  exact Green28R05.leaf_contraction (lt_of_le_of_ne (c.hb 1) (Ne.symm tB1.1)) (lt_of_le_of_ne (c.ha 1) (Ne.symm tA1.1)) (lt_of_le_of_ne (c.ub 2) tB2.2) (lt_of_le_of_ne (c.ua 2) tA2.2)
    bound (bit.resolve_left (ne_of_gt positive))

def profiles07x13 : List Profile :=
  [([.one,.zero,.zero,.zero,.frac,.zero,.frac,.one],[.one,.zero,.one,.zero,.frac,.zero,.zero,.zero,.frac,.zero,.frac,.frac,.frac,.one]),([.one,.zero,.zero,.frac,.zero,.frac,.frac,.one],[.one,.zero,.zero,.frac,.zero,.frac,.zero,.zero,.zero,.frac,.zero,.frac,.frac,.one]),([.one,.frac,.zero,.frac,.zero,.zero,.zero,.one],[.one,.frac,.frac,.frac,.zero,.frac,.zero,.zero,.zero,.frac,.zero,.one,.zero,.one]),([.one,.frac,.frac,.zero,.frac,.zero,.zero,.one],[.one,.frac,.frac,.zero,.frac,.zero,.zero,.zero,.frac,.zero,.frac,.zero,.zero,.one])]

theorem excludes07x13 {A B : Poly} (c : Normalized A B)
    (da : A.natDegree=7) (db : B.natDegree=13) :
    ∀ w∈profiles07x13, ¬(Matches A w.1 ∧ Matches B w.2) := by
  intro w hw
  simp only [profiles07x13, List.mem_cons, List.not_mem_nil, or_false] at hw
  rcases hw with rfl | rfl | rfl | rfl
  · exact leaf07x13_0 c da db
  · exact leaf07x13_1 c da db
  · exact leaf07x13_2 c da db
  · exact leaf07x13_3 c da db

theorem leaf09x11_0 {A B : Poly} (c : Normalized A B)
    (_da : A.natDegree=9) (_db : B.natDegree=11) :
    ¬(Matches A [.one,.zero,.zero,.zero,.zero,.frac,.zero,.frac,.frac,.one] ∧ Matches B [.one,.zero,.zero,.zero,.zero,.frac,.zero,.frac,.frac,.zero,.frac,.one]) := by
  rintro ⟨wa,wb⟩
  have tA0 : A.coeff 0=1 := wa (0,.one) (by decide)
  have tA1 : A.coeff 1=0 := wa (1,.zero) (by decide)
  have tA2 : A.coeff 2=0 := wa (2,.zero) (by decide)
  have tA3 : A.coeff 3=0 := wa (3,.zero) (by decide)
  have tA4 : A.coeff 4=0 := wa (4,.zero) (by decide)
  have tB0 : B.coeff 0=1 := wb (0,.one) (by decide)
  have tB12 : B.coeff 12=0 := coeff_eq_zero_of_natDegree_lt (by omega)
  have tA6 : A.coeff 6=0 := wa (6,.zero) (by decide)
  have tB4 : B.coeff 4=0 := wb (4,.zero) (by decide)
  have tB3 : B.coeff 3=0 := wb (3,.zero) (by decide)
  have tA10 : A.coeff 10=0 := coeff_eq_zero_of_natDegree_lt (by omega)
  have tA11 : A.coeff 11=0 := coeff_eq_zero_of_natDegree_lt (by omega)
  have tA12 : A.coeff 12=0 := coeff_eq_zero_of_natDegree_lt (by omega)
  have tB5 : B.coeff 5≠0 ∧ B.coeff 5≠1 := wb (5,.frac) (by decide)
  have tA5 : A.coeff 5≠0 ∧ A.coeff 5≠1 := wa (5,.frac) (by decide)
  have tA7 : A.coeff 7≠0 ∧ A.coeff 7≠1 := wa (7,.frac) (by decide)
  have tB7 : B.coeff 7≠0 ∧ B.coeff 7≠1 := wb (7,.frac) (by decide)
  have diagonal5 : (A*B).coeff 5=B.coeff 5+A.coeff 5 := by
    rw [diagonal_coeff]
    norm_num [Finset.sum_range_succ, mul_comm, add_comm, tA0,tA1,tA2,tA3,tA4,tB0]
  have diagonal12 : (A*B).coeff 12=B.coeff 5*A.coeff 7+B.coeff 7*A.coeff 5 := by
    rw [diagonal_coeff]
    norm_num [Finset.sum_range_succ, mul_comm, add_comm, tB12,tA1,tA2,tA3,tA4,tA6,tB4,tB3,tA10,tA11,tA12]
  have bound := bound_of_bit (c.bits 5)
  rw [diagonal5] at bound
  have positive : 0 < B.coeff 5*A.coeff 7+B.coeff 7*A.coeff 5 := add_pos (mul_pos (lt_of_le_of_ne (c.hb 5) (Ne.symm tB5.1)) (lt_of_le_of_ne (c.ha 7) (Ne.symm tA7.1))) (mul_pos (lt_of_le_of_ne (c.hb 7) (Ne.symm tB7.1)) (lt_of_le_of_ne (c.ha 5) (Ne.symm tA5.1)))
  have bit := c.bits 12
  rw [diagonal12] at bit
  exact Green28R05.leaf_contraction (lt_of_le_of_ne (c.hb 5) (Ne.symm tB5.1)) (lt_of_le_of_ne (c.ha 5) (Ne.symm tA5.1)) (lt_of_le_of_ne (c.ub 7) tB7.2) (lt_of_le_of_ne (c.ua 7) tA7.2)
    bound (bit.resolve_left (ne_of_gt positive))

theorem leaf09x11_1 {A B : Poly} (c : Normalized A B)
    (_da : A.natDegree=9) (_db : B.natDegree=11) :
    ¬(Matches A [.one,.frac,.frac,.zero,.frac,.zero,.zero,.zero,.zero,.one] ∧ Matches B [.one,.frac,.zero,.frac,.frac,.zero,.frac,.zero,.zero,.zero,.zero,.one]) := by
  rintro ⟨wa,wb⟩
  have tB12 : B.coeff 12=0 := coeff_eq_zero_of_natDegree_lt (by omega)
  have tB11 : B.coeff 11=1 := wb (11,.one) (by decide)
  have tB10 : B.coeff 10=0 := wb (10,.zero) (by decide)
  have tA3 : A.coeff 3=0 := wa (3,.zero) (by decide)
  have tB8 : B.coeff 8=0 := wb (8,.zero) (by decide)
  have tA5 : A.coeff 5=0 := wa (5,.zero) (by decide)
  have tA6 : A.coeff 6=0 := wa (6,.zero) (by decide)
  have tA7 : A.coeff 7=0 := wa (7,.zero) (by decide)
  have tA8 : A.coeff 8=0 := wa (8,.zero) (by decide)
  have tA9 : A.coeff 9=1 := wa (9,.one) (by decide)
  have tA10 : A.coeff 10=0 := coeff_eq_zero_of_natDegree_lt (by omega)
  have tA11 : A.coeff 11=0 := coeff_eq_zero_of_natDegree_lt (by omega)
  have tA12 : A.coeff 12=0 := coeff_eq_zero_of_natDegree_lt (by omega)
  have tB7 : B.coeff 7=0 := wb (7,.zero) (by decide)
  have tB5 : B.coeff 5=0 := wb (5,.zero) (by decide)
  have tA1 : A.coeff 1≠0 ∧ A.coeff 1≠1 := wa (1,.frac) (by decide)
  have tB3 : B.coeff 3≠0 ∧ B.coeff 3≠1 := wb (3,.frac) (by decide)
  have tB6 : B.coeff 6≠0 ∧ B.coeff 6≠1 := wb (6,.frac) (by decide)
  have tA4 : A.coeff 4≠0 ∧ A.coeff 4≠1 := wa (4,.frac) (by decide)
  have diagonal12 : (A*B).coeff 12=A.coeff 1+B.coeff 3 := by
    rw [diagonal_coeff]
    norm_num [Finset.sum_range_succ, mul_comm, add_comm, tB12,tB11,tB10,tA3,tB8,tA5,tA6,tA7,tA8,tA9,tA10,tA11,tA12]
  have diagonal7 : (A*B).coeff 7=A.coeff 1*B.coeff 6+A.coeff 4*B.coeff 3 := by
    rw [diagonal_coeff]
    norm_num [Finset.sum_range_succ, mul_comm, add_comm, tB7,tB5,tA3,tA5,tA6,tA7]
  have bound := bound_of_bit (c.bits 12)
  rw [diagonal12] at bound
  have positive : 0 < A.coeff 1*B.coeff 6+A.coeff 4*B.coeff 3 := add_pos (mul_pos (lt_of_le_of_ne (c.ha 1) (Ne.symm tA1.1)) (lt_of_le_of_ne (c.hb 6) (Ne.symm tB6.1))) (mul_pos (lt_of_le_of_ne (c.ha 4) (Ne.symm tA4.1)) (lt_of_le_of_ne (c.hb 3) (Ne.symm tB3.1)))
  have bit := c.bits 7
  rw [diagonal7] at bit
  exact Green28R05.leaf_contraction (lt_of_le_of_ne (c.ha 1) (Ne.symm tA1.1)) (lt_of_le_of_ne (c.hb 3) (Ne.symm tB3.1)) (lt_of_le_of_ne (c.ua 4) tA4.2) (lt_of_le_of_ne (c.ub 6) tB6.2)
    bound (bit.resolve_left (ne_of_gt positive))

def profiles09x11 : List Profile :=
  [([.one,.zero,.zero,.zero,.zero,.frac,.zero,.frac,.frac,.one],[.one,.zero,.zero,.zero,.zero,.frac,.zero,.frac,.frac,.zero,.frac,.one]),([.one,.frac,.frac,.zero,.frac,.zero,.zero,.zero,.zero,.one],[.one,.frac,.zero,.frac,.frac,.zero,.frac,.zero,.zero,.zero,.zero,.one])]

theorem excludes09x11 {A B : Poly} (c : Normalized A B)
    (da : A.natDegree=9) (db : B.natDegree=11) :
    ∀ w∈profiles09x11, ¬(Matches A w.1 ∧ Matches B w.2) := by
  intro w hw
  simp only [profiles09x11, List.mem_cons, List.not_mem_nil, or_false] at hw
  rcases hw with rfl | rfl
  · exact leaf09x11_0 c da db
  · exact leaf09x11_1 c da db

theorem leaf07x14_0 {A B : Poly} (c : Normalized A B)
    (_da : A.natDegree=7) (_db : B.natDegree=14) :
    ¬(Matches A [.one,.zero,.zero,.frac,.zero,.frac,.frac,.one] ∧ Matches B [.one,.zero,.zero,.frac,.zero,.frac,.frac,.zero,.zero,.zero,.frac,.zero,.frac,.frac,.one]) := by
  rintro ⟨wa,wb⟩
  have tA0 : A.coeff 0=1 := wa (0,.one) (by decide)
  have tA1 : A.coeff 1=0 := wa (1,.zero) (by decide)
  have tA2 : A.coeff 2=0 := wa (2,.zero) (by decide)
  have tB0 : B.coeff 0=1 := wb (0,.one) (by decide)
  have tB8 : B.coeff 8=0 := wb (8,.zero) (by decide)
  have tA4 : A.coeff 4=0 := wa (4,.zero) (by decide)
  have tB2 : B.coeff 2=0 := wb (2,.zero) (by decide)
  have tB1 : B.coeff 1=0 := wb (1,.zero) (by decide)
  have tA8 : A.coeff 8=0 := coeff_eq_zero_of_natDegree_lt (by omega)
  have tB3 : B.coeff 3≠0 ∧ B.coeff 3≠1 := wb (3,.frac) (by decide)
  have tA3 : A.coeff 3≠0 ∧ A.coeff 3≠1 := wa (3,.frac) (by decide)
  have tA5 : A.coeff 5≠0 ∧ A.coeff 5≠1 := wa (5,.frac) (by decide)
  have tB5 : B.coeff 5≠0 ∧ B.coeff 5≠1 := wb (5,.frac) (by decide)
  have diagonal3 : (A*B).coeff 3=B.coeff 3+A.coeff 3 := by
    rw [diagonal_coeff]
    norm_num [Finset.sum_range_succ, mul_comm, add_comm, tA0,tA1,tA2,tB0]
  have diagonal8 : (A*B).coeff 8=B.coeff 3*A.coeff 5+B.coeff 5*A.coeff 3 := by
    rw [diagonal_coeff]
    norm_num [Finset.sum_range_succ, mul_comm, add_comm, tB8,tA1,tA2,tA4,tB2,tB1,tA8]
  have bound := bound_of_bit (c.bits 3)
  rw [diagonal3] at bound
  have positive : 0 < B.coeff 3*A.coeff 5+B.coeff 5*A.coeff 3 := add_pos (mul_pos (lt_of_le_of_ne (c.hb 3) (Ne.symm tB3.1)) (lt_of_le_of_ne (c.ha 5) (Ne.symm tA5.1))) (mul_pos (lt_of_le_of_ne (c.hb 5) (Ne.symm tB5.1)) (lt_of_le_of_ne (c.ha 3) (Ne.symm tA3.1)))
  have bit := c.bits 8
  rw [diagonal8] at bit
  exact Green28R05.leaf_contraction (lt_of_le_of_ne (c.hb 3) (Ne.symm tB3.1)) (lt_of_le_of_ne (c.ha 3) (Ne.symm tA3.1)) (lt_of_le_of_ne (c.ub 5) tB5.2) (lt_of_le_of_ne (c.ua 5) tA5.2)
    bound (bit.resolve_left (ne_of_gt positive))

theorem leaf07x14_1 {A B : Poly} (c : Normalized A B)
    (_da : A.natDegree=7) (_db : B.natDegree=14) :
    ¬(Matches A [.one,.frac,.frac,.zero,.frac,.zero,.zero,.one] ∧ Matches B [.one,.frac,.frac,.zero,.frac,.zero,.zero,.zero,.frac,.frac,.zero,.frac,.zero,.zero,.one]) := by
  rintro ⟨wa,wb⟩
  have tA0 : A.coeff 0=1 := wa (0,.one) (by decide)
  have tB0 : B.coeff 0=1 := wb (0,.one) (by decide)
  have tB3 : B.coeff 3=0 := wb (3,.zero) (by decide)
  have tA3 : A.coeff 3=0 := wa (3,.zero) (by decide)
  have tB1 : B.coeff 1≠0 ∧ B.coeff 1≠1 := wb (1,.frac) (by decide)
  have tA1 : A.coeff 1≠0 ∧ A.coeff 1≠1 := wa (1,.frac) (by decide)
  have tA2 : A.coeff 2≠0 ∧ A.coeff 2≠1 := wa (2,.frac) (by decide)
  have tB2 : B.coeff 2≠0 ∧ B.coeff 2≠1 := wb (2,.frac) (by decide)
  have diagonal1 : (A*B).coeff 1=B.coeff 1+A.coeff 1 := by
    rw [diagonal_coeff]
    norm_num [Finset.sum_range_succ, mul_comm, add_comm, tA0,tB0]
  have diagonal3 : (A*B).coeff 3=B.coeff 1*A.coeff 2+B.coeff 2*A.coeff 1 := by
    rw [diagonal_coeff]
    norm_num [Finset.sum_range_succ, mul_comm, add_comm, tB3,tA3]
  have bound := bound_of_bit (c.bits 1)
  rw [diagonal1] at bound
  have positive : 0 < B.coeff 1*A.coeff 2+B.coeff 2*A.coeff 1 := add_pos (mul_pos (lt_of_le_of_ne (c.hb 1) (Ne.symm tB1.1)) (lt_of_le_of_ne (c.ha 2) (Ne.symm tA2.1))) (mul_pos (lt_of_le_of_ne (c.hb 2) (Ne.symm tB2.1)) (lt_of_le_of_ne (c.ha 1) (Ne.symm tA1.1)))
  have bit := c.bits 3
  rw [diagonal3] at bit
  exact Green28R05.leaf_contraction (lt_of_le_of_ne (c.hb 1) (Ne.symm tB1.1)) (lt_of_le_of_ne (c.ha 1) (Ne.symm tA1.1)) (lt_of_le_of_ne (c.ub 2) tB2.2) (lt_of_le_of_ne (c.ua 2) tA2.2)
    bound (bit.resolve_left (ne_of_gt positive))

def profiles07x14 : List Profile :=
  [([.one,.zero,.zero,.frac,.zero,.frac,.frac,.one],[.one,.zero,.zero,.frac,.zero,.frac,.frac,.zero,.zero,.zero,.frac,.zero,.frac,.frac,.one]),([.one,.frac,.frac,.zero,.frac,.zero,.zero,.one],[.one,.frac,.frac,.zero,.frac,.zero,.zero,.zero,.frac,.frac,.zero,.frac,.zero,.zero,.one])]

theorem excludes07x14 {A B : Poly} (c : Normalized A B)
    (da : A.natDegree=7) (db : B.natDegree=14) :
    ∀ w∈profiles07x14, ¬(Matches A w.1 ∧ Matches B w.2) := by
  intro w hw
  simp only [profiles07x14, List.mem_cons, List.not_mem_nil, or_false] at hw
  rcases hw with rfl | rfl
  · exact leaf07x14_0 c da db
  · exact leaf07x14_1 c da db

end Green28R06

