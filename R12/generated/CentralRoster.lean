import CentralCases0
import CentralCases1
import CentralCases2
import CentralCases3
import CentralCases4
import CentralCases5

namespace Green28R12

set_option maxHeartbeats 4000000 in
theorem certified_all (p q r u : Nat) (qu : q≤u) (room : u+p+r≤5) (pq : 0<p+q) (pr : 0<p+r) :
    Certified p q r u := by
  rcases (show p=0 ∨ p=1 ∨ p=2 ∨ p=3 ∨ p=4 ∨ p=5 by omega) with rfl | rfl | rfl | rfl | rfl | rfl
  · rcases (show q=1 ∨ q=2 ∨ q=3 ∨ q=4 by omega) with rfl | rfl | rfl | rfl
    · rcases (show r=1 ∨ r=2 ∨ r=3 ∨ r=4 by omega) with rfl | rfl | rfl | rfl
      · rcases (show u=1 ∨ u=2 ∨ u=3 ∨ u=4 by omega) with rfl | rfl | rfl | rfl
        · exact case_0_1_1_1
        · exact case_0_1_1_2
        · exact case_0_1_1_3
        · exact case_0_1_1_4
      · rcases (show u=1 ∨ u=2 ∨ u=3 by omega) with rfl | rfl | rfl
        · exact case_0_1_2_1
        · exact case_0_1_2_2
        · exact case_0_1_2_3
      · rcases (show u=1 ∨ u=2 by omega) with rfl | rfl
        · exact case_0_1_3_1
        · exact case_0_1_3_2
      · have ev : u=1 := by omega
        subst u
        exact case_0_1_4_1
    · rcases (show r=1 ∨ r=2 ∨ r=3 by omega) with rfl | rfl | rfl
      · rcases (show u=2 ∨ u=3 ∨ u=4 by omega) with rfl | rfl | rfl
        · exact case_0_2_1_2
        · exact case_0_2_1_3
        · exact case_0_2_1_4
      · rcases (show u=2 ∨ u=3 by omega) with rfl | rfl
        · exact case_0_2_2_2
        · exact case_0_2_2_3
      · have ev : u=2 := by omega
        subst u
        exact case_0_2_3_2
    · rcases (show r=1 ∨ r=2 by omega) with rfl | rfl
      · rcases (show u=3 ∨ u=4 by omega) with rfl | rfl
        · exact case_0_3_1_3
        · exact case_0_3_1_4
      · have ev : u=3 := by omega
        subst u
        exact case_0_3_2_3
    · have ev : r=1 := by omega
      subst r
      have ev : u=4 := by omega
      subst u
      exact case_0_4_1_4
  · rcases (show q=0 ∨ q=1 ∨ q=2 ∨ q=3 ∨ q=4 by omega) with rfl | rfl | rfl | rfl | rfl
    · rcases (show r=0 ∨ r=1 ∨ r=2 ∨ r=3 ∨ r=4 by omega) with rfl | rfl | rfl | rfl | rfl
      · rcases (show u=0 ∨ u=1 ∨ u=2 ∨ u=3 ∨ u=4 by omega) with rfl | rfl | rfl | rfl | rfl
        · exact case_1_0_0_0
        · exact case_1_0_0_1
        · exact case_1_0_0_2
        · exact case_1_0_0_3
        · exact case_1_0_0_4
      · rcases (show u=0 ∨ u=1 ∨ u=2 ∨ u=3 by omega) with rfl | rfl | rfl | rfl
        · exact case_1_0_1_0
        · exact case_1_0_1_1
        · exact case_1_0_1_2
        · exact case_1_0_1_3
      · rcases (show u=0 ∨ u=1 ∨ u=2 by omega) with rfl | rfl | rfl
        · exact case_1_0_2_0
        · exact case_1_0_2_1
        · exact case_1_0_2_2
      · rcases (show u=0 ∨ u=1 by omega) with rfl | rfl
        · exact case_1_0_3_0
        · exact case_1_0_3_1
      · have ev : u=0 := by omega
        subst u
        exact case_1_0_4_0
    · rcases (show r=0 ∨ r=1 ∨ r=2 ∨ r=3 by omega) with rfl | rfl | rfl | rfl
      · rcases (show u=1 ∨ u=2 ∨ u=3 ∨ u=4 by omega) with rfl | rfl | rfl | rfl
        · exact case_1_1_0_1
        · exact case_1_1_0_2
        · exact case_1_1_0_3
        · exact case_1_1_0_4
      · rcases (show u=1 ∨ u=2 ∨ u=3 by omega) with rfl | rfl | rfl
        · exact case_1_1_1_1
        · exact case_1_1_1_2
        · exact case_1_1_1_3
      · rcases (show u=1 ∨ u=2 by omega) with rfl | rfl
        · exact case_1_1_2_1
        · exact case_1_1_2_2
      · have ev : u=1 := by omega
        subst u
        exact case_1_1_3_1
    · rcases (show r=0 ∨ r=1 ∨ r=2 by omega) with rfl | rfl | rfl
      · rcases (show u=2 ∨ u=3 ∨ u=4 by omega) with rfl | rfl | rfl
        · exact case_1_2_0_2
        · exact case_1_2_0_3
        · exact case_1_2_0_4
      · rcases (show u=2 ∨ u=3 by omega) with rfl | rfl
        · exact case_1_2_1_2
        · exact case_1_2_1_3
      · have ev : u=2 := by omega
        subst u
        exact case_1_2_2_2
    · rcases (show r=0 ∨ r=1 by omega) with rfl | rfl
      · rcases (show u=3 ∨ u=4 by omega) with rfl | rfl
        · exact case_1_3_0_3
        · exact case_1_3_0_4
      · have ev : u=3 := by omega
        subst u
        exact case_1_3_1_3
    · have ev : r=0 := by omega
      subst r
      have ev : u=4 := by omega
      subst u
      exact case_1_4_0_4
  · rcases (show q=0 ∨ q=1 ∨ q=2 ∨ q=3 by omega) with rfl | rfl | rfl | rfl
    · rcases (show r=0 ∨ r=1 ∨ r=2 ∨ r=3 by omega) with rfl | rfl | rfl | rfl
      · rcases (show u=0 ∨ u=1 ∨ u=2 ∨ u=3 by omega) with rfl | rfl | rfl | rfl
        · exact case_2_0_0_0
        · exact case_2_0_0_1
        · exact case_2_0_0_2
        · exact case_2_0_0_3
      · rcases (show u=0 ∨ u=1 ∨ u=2 by omega) with rfl | rfl | rfl
        · exact case_2_0_1_0
        · exact case_2_0_1_1
        · exact case_2_0_1_2
      · rcases (show u=0 ∨ u=1 by omega) with rfl | rfl
        · exact case_2_0_2_0
        · exact case_2_0_2_1
      · have ev : u=0 := by omega
        subst u
        exact case_2_0_3_0
    · rcases (show r=0 ∨ r=1 ∨ r=2 by omega) with rfl | rfl | rfl
      · rcases (show u=1 ∨ u=2 ∨ u=3 by omega) with rfl | rfl | rfl
        · exact case_2_1_0_1
        · exact case_2_1_0_2
        · exact case_2_1_0_3
      · rcases (show u=1 ∨ u=2 by omega) with rfl | rfl
        · exact case_2_1_1_1
        · exact case_2_1_1_2
      · have ev : u=1 := by omega
        subst u
        exact case_2_1_2_1
    · rcases (show r=0 ∨ r=1 by omega) with rfl | rfl
      · rcases (show u=2 ∨ u=3 by omega) with rfl | rfl
        · exact case_2_2_0_2
        · exact case_2_2_0_3
      · have ev : u=2 := by omega
        subst u
        exact case_2_2_1_2
    · have ev : r=0 := by omega
      subst r
      have ev : u=3 := by omega
      subst u
      exact case_2_3_0_3
  · rcases (show q=0 ∨ q=1 ∨ q=2 by omega) with rfl | rfl | rfl
    · rcases (show r=0 ∨ r=1 ∨ r=2 by omega) with rfl | rfl | rfl
      · rcases (show u=0 ∨ u=1 ∨ u=2 by omega) with rfl | rfl | rfl
        · exact case_3_0_0_0
        · exact case_3_0_0_1
        · exact case_3_0_0_2
      · rcases (show u=0 ∨ u=1 by omega) with rfl | rfl
        · exact case_3_0_1_0
        · exact case_3_0_1_1
      · have ev : u=0 := by omega
        subst u
        exact case_3_0_2_0
    · rcases (show r=0 ∨ r=1 by omega) with rfl | rfl
      · rcases (show u=1 ∨ u=2 by omega) with rfl | rfl
        · exact case_3_1_0_1
        · exact case_3_1_0_2
      · have ev : u=1 := by omega
        subst u
        exact case_3_1_1_1
    · have ev : r=0 := by omega
      subst r
      have ev : u=2 := by omega
      subst u
      exact case_3_2_0_2
  · rcases (show q=0 ∨ q=1 by omega) with rfl | rfl
    · rcases (show r=0 ∨ r=1 by omega) with rfl | rfl
      · rcases (show u=0 ∨ u=1 by omega) with rfl | rfl
        · exact case_4_0_0_0
        · exact case_4_0_0_1
      · have ev : u=0 := by omega
        subst u
        exact case_4_0_1_0
    · have ev : r=0 := by omega
      subst r
      have ev : u=1 := by omega
      subst u
      exact case_4_1_0_1
  · have ev : q=0 := by omega
    subst q
    have ev : r=0 := by omega
    subst r
    have ev : u=0 := by omega
    subst u
    exact case_5_0_0_0

end Green28R12
