import CentralCheck

namespace Green28R12
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000

private def case_0_1_1_1_tree : Trace := (.clash 38 0 26 12)
theorem case_0_1_1_1 : Certified 0 1 1 1 :=
  ⟨case_0_1_1_1_tree, (rfl : check case_0_1_1_1_tree (initial 0 1 1 1) = true)⟩

private def case_0_1_1_2_tree : Trace := (.sb 26 (.mark 38 13 (.sb 1 (.sb 15 (.mark 26 27 (.clash 26 13 12 27)) (.clash 0 27 12 15)) (.clash 0 13 12 1))) (.clash 38 0 12 26))
theorem case_0_1_1_2 : Certified 0 1 1 2 :=
  ⟨case_0_1_1_2_tree, (rfl : check case_0_1_1_2_tree (initial 0 1 1 2) = true)⟩

private def case_0_1_1_3_tree : Trace := (.sb 26 (.sb 1 (.mark 0 14 (.sb 12 (.mark 12 0 (.clash 12 14 26 0)) (.clash 38 0 26 12))) (.clash 0 27 26 1)) (.clash 38 0 12 26))
theorem case_0_1_1_3 : Certified 0 1 1 3 :=
  ⟨case_0_1_1_3_tree, (rfl : check case_0_1_1_3_tree (initial 0 1 1 3) = true)⟩

private def case_0_1_1_4_tree : Trace := (.clash 0 27 12 15)
theorem case_0_1_1_4 : Certified 0 1 1 4 :=
  ⟨case_0_1_1_4_tree, (rfl : check case_0_1_1_4_tree (initial 0 1 1 4) = true)⟩

private def case_0_1_2_1_tree : Trace := (.clash 38 0 26 12)
theorem case_0_1_2_1 : Certified 0 1 2 1 :=
  ⟨case_0_1_2_1_tree, (rfl : check case_0_1_2_1_tree (initial 0 1 2 1) = true)⟩

private def case_0_1_2_2_tree : Trace := (.mark 26 27 (.clash 26 0 13 13))
theorem case_0_1_2_2 : Certified 0 1 2 2 :=
  ⟨case_0_1_2_2_tree, (rfl : check case_0_1_2_2_tree (initial 0 1 2 2) = true)⟩

private def case_0_1_2_3_tree : Trace := (.clash 0 27 13 14)
theorem case_0_1_2_3 : Certified 0 1 2 3 :=
  ⟨case_0_1_2_3_tree, (rfl : check case_0_1_2_3_tree (initial 0 1 2 3) = true)⟩

private def case_0_1_3_1_tree : Trace := (.clash 38 0 26 12)
theorem case_0_1_3_1 : Certified 0 1 3 1 :=
  ⟨case_0_1_3_1_tree, (rfl : check case_0_1_3_1_tree (initial 0 1 3 1) = true)⟩

private def case_0_1_3_2_tree : Trace := (.clash 0 27 14 13)
theorem case_0_1_3_2 : Certified 0 1 3 2 :=
  ⟨case_0_1_3_2_tree, (rfl : check case_0_1_3_2_tree (initial 0 1 3 2) = true)⟩

private def case_0_1_4_1_tree : Trace := (.clash 0 27 15 12)
theorem case_0_1_4_1 : Certified 0 1 4 1 :=
  ⟨case_0_1_4_1_tree, (rfl : check case_0_1_4_1_tree (initial 0 1 4 1) = true)⟩

private def case_0_2_1_2_tree : Trace := (.clash 38 0 25 13)
theorem case_0_2_1_2 : Certified 0 2 1 2 :=
  ⟨case_0_2_1_2_tree, (rfl : check case_0_2_1_2_tree (initial 0 2 1 2) = true)⟩

private def case_0_2_1_3_tree : Trace := (.mark 12 0 (.clash 12 27 25 14))
theorem case_0_2_1_3 : Certified 0 2 1 3 :=
  ⟨case_0_2_1_3_tree, (rfl : check case_0_2_1_3_tree (initial 0 2 1 3) = true)⟩

private def case_0_2_1_4_tree : Trace := (.clash 0 27 12 15)
theorem case_0_2_1_4 : Certified 0 2 1 4 :=
  ⟨case_0_2_1_4_tree, (rfl : check case_0_2_1_4_tree (initial 0 2 1 4) = true)⟩

private def case_0_2_2_2_tree : Trace := (.clash 38 0 25 13)
theorem case_0_2_2_2 : Certified 0 2 2 2 :=
  ⟨case_0_2_2_2_tree, (rfl : check case_0_2_2_2_tree (initial 0 2 2 2) = true)⟩

private def case_0_2_2_3_tree : Trace := (.clash 0 27 13 14)
theorem case_0_2_2_3 : Certified 0 2 2 3 :=
  ⟨case_0_2_2_3_tree, (rfl : check case_0_2_2_3_tree (initial 0 2 2 3) = true)⟩

private def case_0_2_3_2_tree : Trace := (.clash 0 27 14 13)
theorem case_0_2_3_2 : Certified 0 2 3 2 :=
  ⟨case_0_2_3_2_tree, (rfl : check case_0_2_3_2_tree (initial 0 2 3 2) = true)⟩

private def case_0_3_1_3_tree : Trace := (.clash 38 0 24 14)
theorem case_0_3_1_3 : Certified 0 3 1 3 :=
  ⟨case_0_3_1_3_tree, (rfl : check case_0_3_1_3_tree (initial 0 3 1 3) = true)⟩

private def case_0_3_1_4_tree : Trace := (.clash 0 27 12 15)
theorem case_0_3_1_4 : Certified 0 3 1 4 :=
  ⟨case_0_3_1_4_tree, (rfl : check case_0_3_1_4_tree (initial 0 3 1 4) = true)⟩

private def case_0_3_2_3_tree : Trace := (.clash 0 27 13 14)
theorem case_0_3_2_3 : Certified 0 3 2 3 :=
  ⟨case_0_3_2_3_tree, (rfl : check case_0_3_2_3_tree (initial 0 3 2 3) = true)⟩

private def case_0_4_1_4_tree : Trace := (.clash 0 27 12 15)
theorem case_0_4_1_4 : Certified 0 4 1 4 :=
  ⟨case_0_4_1_4_tree, (rfl : check case_0_4_1_4_tree (initial 0 4 1 4) = true)⟩

end Green28R12
