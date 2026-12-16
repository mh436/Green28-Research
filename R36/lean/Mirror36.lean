import Oriented36

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R04 Green28R06 Green28R16 Green28R17
open Green28R21 Green28R27 Green28R29 Green28R30 Green28R32 Green28R35 FiniteDimensional
namespace Green28R36

variable {A B g U V S P : Poly} {h p t d : ℕ} {φ : Form}

theorem massRange (S : Poly) : mass S=∑ i∈range (S.natDegree+1), |S.coeff i| :=
  S.sum_over_range (f:=fun _ c => |c|) (fun _ => abs_zero)

theorem massReverse (one : S.coeff 0=1) : mass S.reverse=mass S := by
  rw [massRange,massRange,revDegree _ one]
  apply Eq.trans _ (sum_range_reflect (fun i => |S.coeff i|) (S.natDegree+1))
  apply sum_congr rfl
  intro i hi
  have le := Nat.le_of_lt_succ (mem_range.mp hi)
  rw [coeff_reverse,revAt_le le,Nat.add_sub_cancel]

theorem Split.lastRead (s : Split A B U V p t h d φ g P S) (i : ℕ) :
    (φ (B.coeff (h*p+i)):ℝ)=(-1:ℝ)^h*S.coeff i := by
  have e := s.rows h le_rfl
  rw [Nat.sub_self,pow_zero,mul_one,powZ,mul_assoc] at e
  have r := congrArg (fun T : Poly => T.coeff (h*p+i)) e
  dsimp only at r
  rw [coeff_C_mul,shift_read,readTrack,label,Nat.sub_self,pow_zero,one_mul] at r
  exact r

theorem mirrorS (s : Split A B U V p t h d φ g P S)
    (eq : B.natDegree=h*(p+t)+d)
    {U' V' g' P' S' : Poly} (r : Split A.reverse B.reverse U' V' t p h d φ g' P' S') :
    S'=S.reverse := by
  ext i
  rcases le_or_gt i d with le|lt
  · rw [coeff_reverse,s.ds,revAt_le le]
    apply mul_left_cancel₀ (pow_ne_zero h (neg_ne_zero.mpr (one_ne_zero : (1:ℝ)≠0)))
    rw [←s.lastRead,←r.lastRead,coeff_reverse,eq,mul_add,
      revAt_le (by omega : h*t+i≤h*p+h*t+d),
      show h*p+h*t+d-(h*t+i)=h*p+(d-i) by omega]
  rw [coeff_eq_zero_of_natDegree_lt (show S'.natDegree<i by rw [r.ds];exact lt),
    coeff_eq_zero_of_natDegree_lt (show S.reverse.natDegree<i by rw [revDegree _ s.s0,s.ds];exact lt)]

theorem orientOther (s : Split A B U V p t h d φ g P S)
    (H : Normalized A B) (L : Ends A U V p t)
    (dim : finrank ℚ (coeffSpan A)=2) (degree : finrank ℚ (coeffField A)=h+1)
    (top : Top (A.coeff p) h φ) (eq : B.natDegree=h*(p+t)+d) (low : d<h) :
    ∃ U' V' g' P', Ends A.reverse U' V' t p ∧
      Split A.reverse B.reverse U' V' t p h d φ g' P' S.reverse ∧
      finrank ℚ (coeffField A.reverse)=h+1 ∧ Top (A.reverse.coeff t) h φ := by
  have R := reverseNorm H
  have dr : finrank ℚ (coeffSpan A.reverse)=2 := by rwa [revSpan]
  have er : finrank ℚ (coeffField A.reverse)=h+1 := by
    rw [right_rank R.ma R.mb R.bits dr,revSpan,←right_rank H.ma H.mb H.bits dim]
    exact degree
  obtain ⟨Y,Z,i,M⟩ := affine_line R.ma R.a0 dr
  have N := getEnds R M
  have e := (N.boundary R).unique (revBoundary H (L.boundary H))
  have L' : Ends A.reverse Y Z t p := by rwa [←e.1,←e.2]
  have y := (s.leading H L).2.2.2.2.2
  have td := (L.boundary H).2.2.1
  have top' : Top (A.reverse.coeff t) h φ := by rw [coeff_reverse,revAt_le td,←y];exact top
  have eq' : B.reverse.natDegree=h*(t+p)+d := by rw [revDegree _ H.b0,eq,Nat.add_comm t p]
  obtain ⟨g',P',S',r⟩ := smallSplit R L' top' eq' low
  have co := mirrorS s eq r
  exact ⟨Y,Z,g',P',L',co ▸ r,er,top'⟩

end Green28R36
