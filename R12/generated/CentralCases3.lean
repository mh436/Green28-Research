import CentralCheck

namespace Green28R12
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000

private def case_3_0_0_0_tree : Trace := (.mark 0 11 (.sb 13 (.sb 12 (.sa 16 (.sa 38 (.sa 15 (.sa 3 (.mark 14 0 (.clash 14 24 27 11)) (.mark 3 0 (.clash 3 11 14 0))) (.mark 15 0 (.sa 39 (.sa 2 (.sa 3 (.mark 14 0 (.clash 14 24 27 11)) (.mark 3 0 (.clash 3 11 14 0))) (.clash 15 11 2 24)) (.clash 15 24 39 0)))) (.mark 38 11 (.clash 38 0 14 24))) (.mark 16 0 (.clash 16 11 27 0))) (.mark 41 12 (.sa 16 (.sa 40 (.sa 1 (.mark 14 11 (.clash 14 24 27 11)) (.clash 0 12 1 11)) (.clash 41 11 40 12)) (.gap 16 12)))) (.mark 41 13 (.sa 16 (.sa 15 (.sa 39 (.sa 2 (.sa 40 (.mark 27 13 (.clash 27 0 14 13)) (.mark 40 24 (.clash 40 0 27 13))) (.clash 0 13 2 11)) (.clash 41 11 39 13)) (.gap 15 13)) (.gap 16 13)))))
theorem case_3_0_0_0 : Certified 3 0 0 0 :=
  ⟨case_3_0_0_0_tree, (rfl : check case_3_0_0_0_tree (initial 3 0 0 0) = true)⟩

private def case_3_0_0_1_tree : Trace := (.sa 26 (.sb 13 (.mark 41 12 (.sb 11 (.sa 15 (.sa 39 (.mark 27 12 (.sa 3 (.sa 2 (.mark 14 0 (.sa 38 .done (.clash 14 24 38 0))) (.mark 2 0 (.clash 2 12 14 0))) (.clash 27 0 3 24))) (.mark 39 24 (.clash 39 0 27 12))) (.sa 39 (.mark 27 24 (.clash 27 0 15 12)) (.mark 39 24 (.clash 39 0 15 24)))) (.mark 0 11 (.sa 40 (.sa 1 (.mark 14 11 (.clash 14 24 27 11)) (.clash 0 12 1 11)) (.clash 41 11 40 12))))) (.mark 41 13 (.sa 15 (.sa 1 (.mark 0 12 (.sa 40 (.mark 27 13 (.clash 27 0 14 13)) (.clash 41 12 40 13))) (.clash 0 13 1 12)) (.gap 15 13)))) (.sb 11 (.mark 0 12 (.sb 13 (.sa 15 (.sa 38 (.mark 26 24 (.clash 26 0 14 12)) (.mark 38 24 (.clash 38 0 14 24))) (.sa 39 (.mark 27 24 (.clash 27 0 15 12)) (.mark 39 24 (.clash 39 0 15 24)))) (.mark 41 13 (.sa 15 (.sa 40 (.mark 27 13 (.clash 27 0 14 13)) (.clash 41 12 40 13)) (.gap 15 13))))) (.gap 26 11)))
theorem case_3_0_0_1 : Certified 3 0 0 1 :=
  ⟨case_3_0_0_1_tree, (rfl : check case_3_0_0_1_tree (initial 3 0 0 1) = true)⟩

private def case_3_0_0_2_tree : Trace := (.mark 41 13 (.sb 11 (.sb 12 (.sa 38 (.mark 27 24 (.clash 27 0 14 13)) (.mark 38 24 (.clash 38 0 14 24))) (.mark 0 12 (.sa 25 (.sa 40 (.mark 27 13 (.clash 27 0 14 13)) (.clash 41 12 40 13)) (.gap 25 12)))) (.mark 0 11 (.sa 26 (.sa 25 (.sa 39 (.sa 2 (.sa 40 (.mark 27 13 (.clash 27 0 14 13)) (.mark 40 24 (.clash 40 0 27 13))) (.clash 0 13 2 11)) (.clash 41 11 39 13)) (.gap 25 11)) (.gap 26 11)))))
theorem case_3_0_0_2 : Certified 3 0 0 2 :=
  ⟨case_3_0_0_2_tree, (rfl : check case_3_0_0_2_tree (initial 3 0 0 2) = true)⟩

private def case_3_0_1_0_tree : Trace := (.mark 0 11 (.sb 12 (.mark 15 0 (.sa 39 (.sa 2 (.sb 23 (.sa 16 (.sa 40 (.mark 27 24 (.sa 38 (.sa 3 .done (.clash 27 0 3 24)) (.clash 27 11 38 0))) (.mark 40 0 (.clash 40 11 27 24))) (.mark 16 0 (.clash 16 11 27 0))) (.mark 0 23 (.clash 15 23 27 11))) (.clash 15 11 2 24)) (.clash 15 24 39 0))) (.mark 41 12 (.sa 16 (.sa 40 (.sa 1 (.sa 39 (.mark 27 24 (.clash 27 0 15 12)) (.mark 39 24 (.clash 39 0 15 24))) (.clash 0 12 1 11)) (.clash 41 11 40 12)) (.gap 16 12)))))
theorem case_3_0_1_0 : Certified 3 0 1 0 :=
  ⟨case_3_0_1_0_tree, (rfl : check case_3_0_1_0_tree (initial 3 0 1 0) = true)⟩

private def case_3_0_1_1_tree : Trace := (.mark 41 12 (.sa 26 (.sb 23 (.sb 11 (.sa 39 (.mark 27 24 (.clash 27 0 15 12)) (.mark 39 24 (.clash 39 0 15 24))) (.mark 0 11 (.sa 40 (.sa 1 (.sa 39 (.mark 27 24 (.clash 27 0 15 12)) (.mark 39 24 (.clash 39 0 15 24))) (.clash 0 12 1 11)) (.clash 41 11 40 12)))) (.mark 0 23 (.sa 40 (.sa 1 (.sa 38 (.sa 3 (.mark 15 0 (.clash 15 12 27 0)) (.mark 3 0 (.clash 3 12 15 0))) (.mark 38 23 (.clash 38 0 15 23))) (.clash 0 24 1 23)) (.clash 41 23 40 24)))) (.sb 11 (.sb 23 (.sa 39 (.mark 27 24 (.clash 27 0 15 12)) (.mark 39 24 (.clash 39 0 15 24))) (.mark 0 23 (.mark 26 23 (.clash 26 12 15 23)))) (.gap 26 11))))
theorem case_3_0_1_1 : Certified 3 0 1 1 :=
  ⟨case_3_0_1_1_tree, (rfl : check case_3_0_1_1_tree (initial 3 0 1 1) = true)⟩

private def case_3_0_2_0_tree : Trace := (.mark 0 11 (.mark 16 0 (.clash 16 11 27 0)))
theorem case_3_0_2_0 : Certified 3 0 2 0 :=
  ⟨case_3_0_2_0_tree, (rfl : check case_3_0_2_0_tree (initial 3 0 2 0) = true)⟩

private def case_3_1_0_1_tree : Trace := (.mark 0 12 (.sa 15 (.sb 13 (.sb 1 (.sa 38 (.mark 26 24 (.clash 26 0 14 12)) (.mark 38 24 (.clash 38 0 14 24))) (.mark 41 1 (.sa 40 (.sa 1 (.sa 38 (.mark 26 24 (.clash 26 0 14 12)) (.mark 38 24 (.clash 38 0 14 24))) (.clash 0 1 1 0)) (.clash 41 0 40 1)))) (.mark 41 13 (.sa 1 (.sa 40 (.sa 3 (.sa 38 (.mark 26 24 (.clash 26 0 14 12)) (.mark 38 24 (.clash 38 0 14 24))) (.mark 3 13 (.clash 3 24 14 13))) (.clash 41 12 40 13)) (.clash 0 13 1 12)))) (.sb 13 (.sb 1 (.sa 38 (.mark 26 24 (.clash 26 0 14 12)) (.mark 38 24 (.clash 38 0 14 24))) (.mark 15 1 (.clash 15 0 14 1))) (.gap 15 13))))
theorem case_3_1_0_1 : Certified 3 1 0 1 :=
  ⟨case_3_1_0_1_tree, (rfl : check case_3_1_0_1_tree (initial 3 1 0 1) = true)⟩

private def case_3_1_0_2_tree : Trace := (.mark 41 13 (.sb 12 (.mark 26 24 (.sa 2 (.sa 39 (.sb 1 (.sa 25 (.sa 38 (.mark 14 24 (.sa 3 (.sa 1 .done (.clash 14 0 1 13)) (.clash 14 13 3 24))) (.mark 38 13 (.clash 38 0 14 24))) (.mark 25 24 (.clash 25 13 14 24))) (.mark 14 1 (.clash 14 13 26 1))) (.clash 26 13 39 0)) (.clash 26 0 2 24))) (.mark 0 12 (.sa 25 (.sa 1 (.sa 40 (.sa 3 (.sa 38 (.mark 26 24 (.clash 26 0 14 12)) (.mark 38 24 (.clash 38 0 14 24))) (.mark 3 13 (.clash 3 24 14 13))) (.clash 41 12 40 13)) (.clash 0 13 1 12)) (.gap 25 12)))))
theorem case_3_1_0_2 : Certified 3 1 0 2 :=
  ⟨case_3_1_0_2_tree, (rfl : check case_3_1_0_2_tree (initial 3 1 0 2) = true)⟩

private def case_3_1_1_1_tree : Trace := (.mark 0 12 (.sb 23 (.sb 1 (.sa 38 (.mark 26 12 (.sa 2 (.sa 3 (.mark 15 0 (.sa 39 .done (.clash 15 24 39 0))) (.mark 3 0 (.clash 3 12 15 0))) (.clash 26 0 2 24))) (.mark 38 24 (.clash 38 0 26 12))) (.mark 15 1 (.clash 15 12 26 1))) (.mark 0 23 (.mark 26 23 (.clash 26 12 15 23)))))
theorem case_3_1_1_1 : Certified 3 1 1 1 :=
  ⟨case_3_1_1_1_tree, (rfl : check case_3_1_1_1_tree (initial 3 1 1 1) = true)⟩

private def case_3_2_0_2_tree : Trace := (.mark 0 13 (.mark 25 24 (.clash 25 13 14 24)))
theorem case_3_2_0_2 : Certified 3 2 0 2 :=
  ⟨case_3_2_0_2_tree, (rfl : check case_3_2_0_2_tree (initial 3 2 0 2) = true)⟩

end Green28R12
