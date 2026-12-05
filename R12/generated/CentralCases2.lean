import CentralCheck

namespace Green28R12
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000

private def case_2_0_0_0_tree : Trace := (.mark 0 11 (.mark 13 11 (.clash 13 25 27 11)))
theorem case_2_0_0_0 : Certified 2 0 0 0 :=
  ⟨case_2_0_0_0_tree, (rfl : check case_2_0_0_0_tree (initial 2 0 0 0) = true)⟩

private def case_2_0_0_1_tree : Trace := (.clash 0 25 13 12)
theorem case_2_0_0_1 : Certified 2 0 0 1 :=
  ⟨case_2_0_0_1_tree, (rfl : check case_2_0_0_1_tree (initial 2 0 0 1) = true)⟩

private def case_2_0_0_2_tree : Trace := (.clash 40 0 27 13)
theorem case_2_0_0_2 : Certified 2 0 0 2 :=
  ⟨case_2_0_0_2_tree, (rfl : check case_2_0_0_2_tree (initial 2 0 0 2) = true)⟩

private def case_2_0_0_3_tree : Trace := (.mark 27 14 (.clash 27 0 13 14))
theorem case_2_0_0_3 : Certified 2 0 0 3 :=
  ⟨case_2_0_0_3_tree, (rfl : check case_2_0_0_3_tree (initial 2 0 0 3) = true)⟩

private def case_2_0_1_0_tree : Trace := (.clash 0 25 14 11)
theorem case_2_0_1_0 : Certified 2 0 1 0 :=
  ⟨case_2_0_1_0_tree, (rfl : check case_2_0_1_0_tree (initial 2 0 1 0) = true)⟩

private def case_2_0_1_1_tree : Trace := (.sb 11 (.mark 0 12 (.clash 40 12 27 25)) (.clash 0 25 14 11))
theorem case_2_0_1_1 : Certified 2 0 1 1 :=
  ⟨case_2_0_1_1_tree, (rfl : check case_2_0_1_1_tree (initial 2 0 1 1) = true)⟩

private def case_2_0_1_2_tree : Trace := (.clash 40 0 27 13)
theorem case_2_0_1_2 : Certified 2 0 1 2 :=
  ⟨case_2_0_1_2_tree, (rfl : check case_2_0_1_2_tree (initial 2 0 1 2) = true)⟩

private def case_2_0_2_0_tree : Trace := (.clash 40 0 15 25)
theorem case_2_0_2_0 : Certified 2 0 2 0 :=
  ⟨case_2_0_2_0_tree, (rfl : check case_2_0_2_0_tree (initial 2 0 2 0) = true)⟩

private def case_2_0_2_1_tree : Trace := (.clash 40 0 15 25)
theorem case_2_0_2_1 : Certified 2 0 2 1 :=
  ⟨case_2_0_2_1_tree, (rfl : check case_2_0_2_1_tree (initial 2 0 2 1) = true)⟩

private def case_2_0_3_0_tree : Trace := (.mark 0 11 (.mark 16 0 (.clash 16 11 27 0)))
theorem case_2_0_3_0 : Certified 2 0 3 0 :=
  ⟨case_2_0_3_0_tree, (rfl : check case_2_0_3_0_tree (initial 2 0 3 0) = true)⟩

private def case_2_1_0_1_tree : Trace := (.clash 0 25 13 12)
theorem case_2_1_0_1 : Certified 2 1 0 1 :=
  ⟨case_2_1_0_1_tree, (rfl : check case_2_1_0_1_tree (initial 2 1 0 1) = true)⟩

private def case_2_1_0_2_tree : Trace := (.sb 14 (.mark 40 13 (.clash 0 13 13 0)) (.clash 40 0 26 14))
theorem case_2_1_0_2 : Certified 2 1 0 2 :=
  ⟨case_2_1_0_2_tree, (rfl : check case_2_1_0_2_tree (initial 2 1 0 2) = true)⟩

private def case_2_1_0_3_tree : Trace := (.clash 40 0 26 14)
theorem case_2_1_0_3 : Certified 2 1 0 3 :=
  ⟨case_2_1_0_3_tree, (rfl : check case_2_1_0_3_tree (initial 2 1 0 3) = true)⟩

private def case_2_1_1_1_tree : Trace := (.mark 0 12 (.sa 15 (.sb 13 (.sb 24 (.sb 1 (.sa 39 (.mark 14 25 (.clash 14 12 26 0)) (.mark 39 25 (.clash 39 0 14 25))) (.mark 14 1 (.clash 14 12 26 0))) (.mark 0 24 (.sa 39 (.mark 26 25 (.clash 26 0 14 12)) (.clash 40 24 39 25)))) (.mark 40 13 (.sa 39 (.sa 1 (.sa 38 (.mark 26 25 (.clash 26 0 14 12)) (.mark 38 25 (.clash 38 0 26 12))) (.clash 0 13 1 12)) (.clash 40 12 39 13)))) (.clash 40 0 15 25)))
theorem case_2_1_1_1 : Certified 2 1 1 1 :=
  ⟨case_2_1_1_1_tree, (rfl : check case_2_1_1_1_tree (initial 2 1 1 1) = true)⟩

private def case_2_1_1_2_tree : Trace := (.mark 40 13 (.sa 25 (.sb 12 (.sb 1 (.sb 24 (.sa 39 (.sa 1 (.mark 14 0 (.clash 14 25 26 13)) (.mark 1 0 (.clash 1 13 14 0))) (.mark 39 13 (.clash 39 0 14 25))) (.mark 0 24 (.mark 26 24 (.clash 26 13 14 25)))) (.mark 40 1 (.sa 39 (.sa 1 (.mark 14 0 (.clash 14 13 26 1)) (.clash 0 1 1 0)) (.clash 40 0 39 1)))) (.mark 0 12 (.sa 39 (.sa 1 (.sa 38 (.mark 26 25 (.clash 26 0 14 12)) (.mark 38 25 (.clash 38 0 26 12))) (.clash 0 13 1 12)) (.clash 40 12 39 13)))) (.clash 0 25 25 0)))
theorem case_2_1_1_2 : Certified 2 1 1 2 :=
  ⟨case_2_1_1_2_tree, (rfl : check case_2_1_1_2_tree (initial 2 1 1 2) = true)⟩

private def case_2_1_2_1_tree : Trace := (.clash 40 0 15 25)
theorem case_2_1_2_1 : Certified 2 1 2 1 :=
  ⟨case_2_1_2_1_tree, (rfl : check case_2_1_2_1_tree (initial 2 1 2 1) = true)⟩

private def case_2_2_0_2_tree : Trace := (.clash 0 25 25 0)
theorem case_2_2_0_2 : Certified 2 2 0 2 :=
  ⟨case_2_2_0_2_tree, (rfl : check case_2_2_0_2_tree (initial 2 2 0 2) = true)⟩

private def case_2_2_0_3_tree : Trace := (.clash 0 25 25 0)
theorem case_2_2_0_3 : Certified 2 2 0 3 :=
  ⟨case_2_2_0_3_tree, (rfl : check case_2_2_0_3_tree (initial 2 2 0 3) = true)⟩

private def case_2_2_1_2_tree : Trace := (.clash 0 25 25 0)
theorem case_2_2_1_2 : Certified 2 2 1 2 :=
  ⟨case_2_2_1_2_tree, (rfl : check case_2_2_1_2_tree (initial 2 2 1 2) = true)⟩

private def case_2_3_0_3_tree : Trace := (.mark 13 0 (.clash 13 25 24 14))
theorem case_2_3_0_3 : Certified 2 3 0 3 :=
  ⟨case_2_3_0_3_tree, (rfl : check case_2_3_0_3_tree (initial 2 3 0 3) = true)⟩

end Green28R12
