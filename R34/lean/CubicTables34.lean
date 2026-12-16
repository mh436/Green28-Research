import Registry34
import EarlyUnits34
import Green28.Fairness

noncomputable section
open Polynomial Green28
namespace Green28R34

variable {t : Row} {a : ℝ} {A B : Poly} {i : ℕ}

/-- Direct normalized interface. There is no multiplicity restriction, and no
    requirement that any particular extra coefficient of B actually occur. -/
theorem exclude34 (list : Listed i t) (ne4 : i ≠ 4) (ne5 : i ≠ 5)
    (rel : Cubic t a) (h : Fits t a A B) : False := by
  obtain ⟨root,test⟩ := checked list ne4 ne5
  exact impossible_of_screen h rel (independent_of_check root rel) test

theorem possible_numbers (list : Listed i t) (rel : Cubic t a) (h : Fits t a A B) :
    i = 4 ∨ i = 5 := by
  by_cases e : i = 4
  · exact .inl e
  exact .inr (by by_contra ne; exact exclude34 list e ne rel h)

/-- Dropping the two initial zero strings preserves the binary product. -/
theorem shiftedProduct (bits : Binary (A*B)) :
    Binary (down A A.natTrailingDegree * down B B.natTrailingDegree) := by
  let x := A.natTrailingDegree
  let y := B.natTrailingDegree
  have lo (P : Poly) (n : ℕ) (h : P.coeff n ≠ 0) : P.natTrailingDegree ≤ n :=
    le_of_not_gt fun lt => h (coeff_eq_zero_of_lt_natTrailingDegree lt)
  have e : X^(x+y)*(down A x * down B y) = cut (A*B) (x+y ≤ ·) := by
    calc
      _ = (X^x * down A x) * (X^y * down B y) := by rw [pow_add]; ac_rfl
      _ = _ := by
        rw [raise_down,raise_down]
        symm
        apply cut_mul
        intro m n hm hn
        have lm : x ≤ m := lo A m hm
        have ln : y ≤ n := lo B n hn
        exact iff_of_true (add_le_add lm ln) ⟨lm,ln⟩
  intro n
  have g := congrArg (fun P : Poly => P.coeff (n+(x+y))) e
  dsimp only at g
  rw [coeff_X_pow_mul, coeff_cut, if_pos (by omega)] at g
  change (down A x * down B y).coeff n = 0 ∨ (down A x * down B y).coeff n = 1
  rw [g]
  exact bits _

/-- Full real-polynomial interface, including optional initial zeros and
    without assuming that the non-unit coefficient on the left is used. -/
theorem binary_of_catalogue (list : Listed i t) (ne4 : i ≠ 4) (ne5 : i ≠ 5)
    (pos : 0 < a) (lt : a < 1) (rel : Cubic t a)
    (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B)
    (bits : Binary (A*B)) (left : ∀ j, LeftSet a (A.coeff j))
    (right : ∀ j, RightSet t a (B.coeff j)) : Binary A ∧ Binary B := by
  let x := A.natTrailingDegree
  let y := B.natTrailingDegree
  let P := down A x
  let S := down B y
  have bs : Binary (P*S) := shiftedProduct bits
  have hp : Nonneg P := fun j => by simp only [P,coeff_down]; exact ha _
  have hs : Nonneg S := fun j => by simp only [S,coeff_down]; exact hb _
  have swap : Binary (B*A) := by rwa [mul_comm]
  have h0 : P.coeff 0 ≠ 0 := by
    simpa only [P,x,coeff_down,Nat.zero_add] using coeff_natTrailingDegree_ne_zero.mpr ma.ne_zero
  have g0 : S.coeff 0 ≠ 0 := by
    simpa only [S,y,coeff_down,Nat.zero_add] using coeff_natTrailingDegree_ne_zero.mpr mb.ne_zero
  have r0 := bs 0
  rw [mul_coeff_zero] at r0
  have up : P.coeff 0 ≤ 1 := by simp only [P,coeff_down]; exact coeff_bound A B mb ha hb bits _
  have us : S.coeff 0 ≤ 1 := by simp only [S,coeff_down]; exact coeff_bound B A ma hb ha swap _
  obtain ⟨sp,ss⟩ := one_pair (hp 0) (hs 0) up us (r0.resolve_left (mul_ne_zero h0 g0))
  have binary : Binary A := by
    intro j
    rcases left j with zero|one|given
    · exact .inl zero
    · exact .inr one
    have hj : x ≤ j := by
      by_contra h
      have z : A.coeff j = 0 := coeff_eq_zero_of_lt_natTrailingDegree (not_le.mp h)
      exact pos.ne (z.symm.trans given)
    exact (exclude34 (A:=P) (B:=S) list ne4 ne5 rel
      ⟨pos,lt,sp,ss,hp,hs,bs,fun n => by simp only [P,coeff_down]; exact left _,
        fun n => by simp only [S,coeff_down]; exact right _,
        ⟨j-x,by simpa only [P,coeff_down,Nat.sub_add_cancel hj] using given⟩⟩).elim
  exact ⟨binary, binary_cofactor B A ma binary hb ha swap⟩

/-- The two rows retained by the prefix test still force a second
    simultaneous complementary pair and two early units on the left. -/
theorem forced_positions (list : Listed i t) (rel : Cubic t a) (c : Fits t a A B) :
    (i = 4 ∨ i = 5) ∧
    ∃ p n : ℕ, 3 ≤ p ∧ p < n ∧ n < 3*p ∧ n ≠ 2*p ∧ (i = 4 → n < 2*p) ∧
      (∀ j < p, A.coeff j = 0 ∨ A.coeff j = 1) ∧
      A.coeff p = a ∧ B.coeff p = 1-a ∧ A.coeff n = a ∧ B.coeff n = 1-a ∧
      B.coeff (n+p) = 2*a^2-1 ∧
      ∃ j k, 0 < j ∧ j < k ∧ k < p ∧ A.coeff j = 1 ∧ A.coeff k = 1 := by
  have alt : (i = 4 ∧ t = row04) ∨ (i = 5 ∧ t = row05) := by
    rcases list with h|h|h|h
    · exact Or.inl h
    · exact Or.inr h
    · obtain ⟨_,rfl⟩ := h
      exact (impossible_of_screen c rel (independent_of_check (by rfl) rel) deep_check).elim
    · have g := List.all_eq_true.mp remainingChecks _ h
      simp only [Bool.and_eq_true] at g
      exact (impossible_of_screen c rel (independent_of_check g.1 rel) g.2).elim
  have last : LastTwo t := alt.imp And.right And.right
  have chk : rootCheck t = true := by rcases last with rfl|rfl <;> rfl
  have ind := independent_of_check chk rel
  obtain ⟨tr,la,lb⟩ := c.trace rel ind
  have law : jumpLaw t (decide (i ≠ 4)) = true := by
    rcases alt with ⟨rfl,rfl⟩|⟨rfl,rfl⟩
    · exact local_laws.1
    · exact local_laws.2
  obtain ⟨n,gt,bd,ne,sm,lo,jn,dn⟩ := tr.next_joint law
  have early := tr.early_two last c ind la lb gt bd lo jn dn
  have p3 : 3 ≤ tr.p := by
    obtain ⟨j,k,h1,h2,h3,_⟩ := early
    omega
  simp only [joint,doubled,Bool.and_eq_true,beq_iff_eq] at jn dn
  refine ⟨alt.imp And.left And.left,tr.p,n,p3,gt,bd,ne,fun he => sm (by simp [he]),?_,
    ?_,?_,?_,?_,?_,early⟩
  · intro j hj
    by_cases hj0 : j=0
    · exact .inr (hj0 ▸ c.a0)
    rw [la]
    have hz := tr.quiet j hj
    rw [tr.v] at hz
    exact ((vFlag a t (tr.L j) (tr.legal j (Nat.pos_of_ne_zero hj0))).resolve_right
      (fun h => zero_ne_one (hz.symm.trans h.1))).2
  · simp [la,tr.first,touch,WeightA]
  · simp [lb,tr.first,touch,WeightB]
  · simp [la,WeightA,jn.1.1.1.1,jn.1.1.1.2]
  · simp [lb,WeightB,jn.1.1.2,jn.1.2,jn.2]
  · simp [lb,WeightB,dn.1.1,dn.1.2,dn.2]
    ring

end Green28R34
