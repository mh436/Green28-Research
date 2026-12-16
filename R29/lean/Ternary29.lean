import Fresh29

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R06 Green28R16 Green28R17 Green28R21 Green28R22 Green28R27
namespace Green28R29

def alpha (u : ℝ) : ℕ → ℝ
  | 0 => 1
  | k+1 => 1-u*alpha u k

def beta (u : ℝ) : ℕ → ℝ
  | 0 => 0
  | k+1 => 1-alpha u (k+1)-u*beta u k

variable {A B : Poly} {p : ℕ} (S : Single A B p)
include S

theorem ternary_units (two : (units A).card=2) :
    (units A).erase 0={A.natDegree} := by
  have h:=card_erase_add_one (mem_units.mpr S.a0)
  have :=S.ends
  symm
  apply eq_of_subset_of_card_le
  · exact singleton_subset_iff.mpr (mem_erase.mpr ⟨by omega,mem_units.mpr S.ma.coeff_natDegree⟩)
  rw [card_singleton];omega

theorem ternary_row (two : (units A).card=2) (j : ℕ) :
    B.coeff j=(A*B).coeff j-A.coeff p*slot B p j-slot B A.natDegree j := by
  simpa only [ternary_units S two,sum_singleton] using triangular_row S j

theorem clear_step (two : (units A).card=2) {j : ℕ} (early : j<2*A.natDegree)
    (clear : slot B A.natDegree j=0) (pos : 0<B.coeff j) :
    slot B A.natDegree (p+j)=0 := by
  have u:=S.positive
  by_cases fits : A.natDegree≤p+j
  swap
  · simp [slot,fits]
  have shift : slot B p (p+j-A.natDegree)=0:=by
    by_cases dj : A.natDegree≤j
    · rw [slot,if_pos dj] at clear
      rw [slot,if_pos (by omega),show p+j-A.natDegree-p=j-A.natDegree by omega,clear]
    rw [slot,if_neg (by omega)]
  have low : slot B A.natDegree (p+j-A.natDegree)=0 ∨
      slot B A.natDegree (p+j-A.natDegree)=1:=by
    unfold slot
    split
    · exact low_bit S (by omega)
    exact Or.inl rfl
  have e:=ternary_row S two (p+j-A.natDegree)
  rw [shift,mul_zero,sub_zero] at e
  have row:=ternary_row S two (p+j)
  rw [slot,if_pos (by omega),show p+j-p=j by omega] at row
  have br:=S.live (mem_support_iff.mpr pos.ne')
  rw [br,slot,if_pos fits] at row
  rw [slot,if_pos fits]
  have h:=mul_pos u pos
  have a:=S.hb (p+j-A.natDegree)
  have b:=S.hb (p+j)
  rcases low with l|l <;> rcases S.bits (p+j-A.natDegree) with t|t <;>
    linarith only [e,row,h,a,b,l,t]

theorem two_columns (two : (units A).card=2) (k : ℕ)
    (early : (k-1)*p < 2*A.natDegree) :
    slot B A.natDegree (k*p)=0 ∧ 0<B.coeff (k*p) ∧
    B.coeff (k*p)=alpha (A.coeff p) k ∧
    B.coeff (A.natDegree+k*p)=beta (A.coeff p) k ∧
    (0<k → k*p∈fracs B) := by
  have en:=S.ends
  induction k with
  | zero =>
    have h:=(fresh_unit S (mem_units.mpr S.ma.coeff_natDegree) (by omega)).1
    simp [slot,show ¬ A.natDegree≤0 by omega,h,S.b0,alpha,beta]
  | succ k ih =>
    rw [Nat.succ_sub_one] at early
    obtain ⟨cl,pos,a,b,_⟩:=ih ((Nat.mul_le_mul_right p (Nat.sub_le k 1)).trans_lt early)
    have clear:=clear_step S two early cl pos
    rw [Nat.succ_mul,Nat.add_comm (k*p) p]
    have row:=ternary_row S two (p+k*p)
    rw [S.live (mem_support_iff.mpr pos.ne'),clear,slot,if_pos (by omega),
      show p+k*p-p=k*p by omega,sub_zero] at row
    have good:=mul_pos S.positive pos
    have lt:=(mul_le_of_le_one_right S.positive.le (S.toNormalized.ub (k*p))).trans_lt S.below
    have positive : 0<B.coeff (p+k*p):=by linarith only [row,lt]
    have eq : B.coeff (p+k*p)=alpha (A.coeff p) (k+1):=by rw [row,a,alpha]
    refine ⟨clear,positive,eq,?_,fun _=>mem_fracs.mpr ⟨positive.ne',by linarith only [row,good]⟩⟩
    have hit:=nonzero_sum A B S.ha S.hb (i:=A.natDegree) (S.ma.coeff_natDegree ▸ one_ne_zero) positive.ne'
    have top:=ternary_row S two (A.natDegree+(p+k*p))
    rw [(S.bits _).resolve_left hit,slot,if_pos (by omega),slot,if_pos (by omega),
        show A.natDegree+(p+k*p)-p=A.natDegree+k*p by omega,
        show A.natDegree+(p+k*p)-A.natDegree=p+k*p by omega,eq,b] at top
    rw [beta];linarith only [top]

end Green28R29
