import Pass109R
import Balanced109R
import Closed103

namespace G103.Algebra.Zones109
set_option maxRecDepth 12000
set_option maxHeartbeats 22000000

variable {a : ℝ} {m k : ℕ} {ι : Type*}

theorem deny0 (ha : Root a) (u : ArrayProof a m k ι)
    (lo : 7*k ≤ 30*m) (hi : 3*m < 1*k) : False := by
  have left : 7*(k:ℝ) ≤ 30*m := by exact_mod_cast lo
  have right : 3*(m:ℝ) < 1*k := by exact_mod_cast hi
  apply obstruction ha u (score0 ha) bal0 (by simp)
  apply negmix ha end0 _ _ ((30*(m:ℝ)-7*k)/9) ((1*(k:ℝ)-3*m)/9) <;> norm_num <;> linarith

theorem deny1 (ha : Root a) (u : ArrayProof a m k ι)
    (lo : 1*k ≤ 3*m) (hi : 15*m < 7*k) : False := by
  have left : 1*(k:ℝ) ≤ 3*m := by exact_mod_cast lo
  have right : 15*(m:ℝ) < 7*k := by exact_mod_cast hi
  apply obstruction ha u (score1 ha) bal1 (by simp)
  apply negmix ha end1 _ _ ((3*(m:ℝ)-1*k)/6) ((7*(k:ℝ)-15*m)/6) <;> norm_num <;> linarith

theorem deny2 (ha : Root a) (u : ArrayProof a m k ι)
    (lo : 7*k ≤ 15*m) (hi : 15*m < 8*k) : False := by
  have left : 7*(k:ℝ) ≤ 15*m := by exact_mod_cast lo
  have right : 15*(m:ℝ) < 8*k := by exact_mod_cast hi
  apply obstruction ha u (score2 ha) bal2 (by simp)
  apply negmix ha end2 _ _ ((15*(m:ℝ)-7*k)/15) ((8*(k:ℝ)-15*m)/15) <;> norm_num <;> linarith

theorem deny3 (ha : Root a) (u : ArrayProof a m k ι)
    (lo : 8*k ≤ 15*m) (hi : 5*m < 3*k) : False := by
  have left : 8*(k:ℝ) ≤ 15*m := by exact_mod_cast lo
  have right : 5*(m:ℝ) < 3*k := by exact_mod_cast hi
  apply obstruction ha u (score3 ha) bal3 (by simp)
  apply negmix ha end3 _ _ ((15*(m:ℝ)-8*k)/5) ((3*(k:ℝ)-5*m)/5) <;> norm_num <;> linarith

theorem deny4 (ha : Root a) (u : ArrayProof a m k ι)
    (lo : 3*k ≤ 5*m) (hi : 30*m < 23*k) : False := by
  have left : 3*(k:ℝ) ≤ 5*m := by exact_mod_cast lo
  have right : 30*(m:ℝ) < 23*k := by exact_mod_cast hi
  apply obstruction ha u (score4 ha) bal4 (by simp)
  apply negmix ha end4 _ _ ((5*(m:ℝ)-3*k)/25) ((23*(k:ℝ)-30*m)/25) <;> norm_num <;> linarith

theorem deny5 (ha : Root a) (u : ArrayProof a m k ι)
    (lo : 23*k ≤ 30*m) (hi : 15*m < 13*k) : False := by
  have left : 23*(k:ℝ) ≤ 30*m := by exact_mod_cast lo
  have right : 15*(m:ℝ) < 13*k := by exact_mod_cast hi
  apply obstruction ha u (score5 ha) bal5 (by simp)
  apply negmix ha end5 _ _ ((30*(m:ℝ)-23*k)/45) ((13*(k:ℝ)-15*m)/45) <;> norm_num <;> linarith

theorem deny6 (ha : Root a) (u : ArrayProof a m k ι) (hk : 0 < k)
    (lo : 13*k ≤ 15*m) (hi : 10*m ≤ 11*k) : False := by
  have left : 13*(k:ℝ) ≤ 15*m := by exact_mod_cast lo
  have right : 10*(m:ℝ) ≤ 11*k := by exact_mod_cast hi
  apply obstruction ha u (score6 ha) bal6 (by simp)
  by_cases h : 10*m < 11*k
  · have h' : 10*(m:ℝ)<11*k := by exact_mod_cast h
    apply negmix ha end6 _ _ ((15*(m:ℝ)-13*k)/35) ((11*(k:ℝ)-10*m)/35) <;> norm_num <;> linarith
  · have h' : 10*(m:ℝ)=11*k := by exact_mod_cast (show 10*m=11*k by omega)
    have kp : 0<(k:ℝ) := by exact_mod_cast hk
    apply negmix ha last6 _ _ ((11*(k:ℝ)-10*m)/35) ((15*(m:ℝ)-13*k)/35) <;> norm_num <;> linarith

theorem deny7 (ha : Root a) (u : ArrayProof a m k ι)
    (lo : 35*k ≤ 27*m) (hi : 3*m < 4*k) : False := by
  have left : 35*(k:ℝ) ≤ 27*m := by exact_mod_cast lo
  have right : 3*(m:ℝ) < 4*k := by exact_mod_cast hi
  apply obstruction ha u (score7 ha) bal7 (by simp)
  apply negmix ha end7 _ _ ((27*(m:ℝ)-35*k)/3) ((4*(k:ℝ)-3*m)/3) <;> norm_num <;> linarith

def Counts (m k : ℕ) : Prop :=
  (7*k ≤ 30*m ∧ 10*m ≤ 11*k) ∨ 35*k ≤ 27*m

theorem reject (ha : Root a) (u : ArrayProof a m k ι) (hk : 0<k) (cnt : Counts m k) :
    False := by
  rcases cnt with ⟨left,right⟩ | high
  ·
    by_cases split0 : 3*m < 1*k
    · exact deny0 ha u (by omega) split0
    by_cases split1 : 15*m < 7*k
    · exact deny1 ha u (by omega) split1
    by_cases split2 : 15*m < 8*k
    · exact deny2 ha u (by omega) split2
    by_cases split3 : 5*m < 3*k
    · exact deny3 ha u (by omega) split3
    by_cases split4 : 30*m < 23*k
    · exact deny4 ha u (by omega) split4
    by_cases split5 : 15*m < 13*k
    · exact deny5 ha u (by omega) split5
    exact deny6 ha u hk (by omega) right
  · by_cases orig : 4*k ≤ 3*m
    · exact high_slope ha u hk orig
    · exact deny7 ha u high (by omega)

#print Counts
#check reject
#print axioms reject
end G103.Algebra.Zones109
