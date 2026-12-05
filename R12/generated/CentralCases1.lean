import CentralCheck

namespace Green28R12
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000

private def case_1_0_0_0_tree : Trace := (.mark 0 11 (.mark 12 11 (.clash 12 26 27 11)))
theorem case_1_0_0_0 : Certified 1 0 0 0 :=
  ⟨case_1_0_0_0_tree, (rfl : check case_1_0_0_0_tree (initial 1 0 0 0) = true)⟩

private def case_1_0_0_1_tree : Trace := (.clash 39 0 27 12)
theorem case_1_0_0_1 : Certified 1 0 0 1 :=
  ⟨case_1_0_0_1_tree, (rfl : check case_1_0_0_1_tree (initial 1 0 0 1) = true)⟩

private def case_1_0_0_2_tree : Trace := (.sa 26 (.sa 13 (.sb 14 (.mark 39 13 (.sb 12 (.sa 25 (.sa 14 (.mark 12 13 (.mark 27 13 (.sb 15 (.sb 11 (.sa 38 (.sa 1 .done (.clash 27 0 1 26)) (.clash 12 26 38 0)) (.clash 12 26 27 11)) (.clash 27 0 12 15)))) (.sb 15 (.mark 27 26 (.clash 27 0 14 13)) (.gap 14 15))) (.sb 11 (.mark 12 0 (.clash 12 13 25 0)) (.gap 25 11))) (.clash 39 0 27 12))) (.clash 0 26 12 14)) (.clash 0 26 13 13)) (.clash 0 26 26 0))
theorem case_1_0_0_2 : Certified 1 0 0 2 :=
  ⟨case_1_0_0_2_tree, (rfl : check case_1_0_0_2_tree (initial 1 0 0 2) = true)⟩

private def case_1_0_0_3_tree : Trace := (.clash 0 26 12 14)
theorem case_1_0_0_3 : Certified 1 0 0 3 :=
  ⟨case_1_0_0_3_tree, (rfl : check case_1_0_0_3_tree (initial 1 0 0 3) = true)⟩

private def case_1_0_0_4_tree : Trace := (.mark 27 15 (.clash 27 0 12 15))
theorem case_1_0_0_4 : Certified 1 0 0 4 :=
  ⟨case_1_0_0_4_tree, (rfl : check case_1_0_0_4_tree (initial 1 0 0 4) = true)⟩

private def case_1_0_1_0_tree : Trace := (.clash 39 0 13 26)
theorem case_1_0_1_0 : Certified 1 0 1 0 :=
  ⟨case_1_0_1_0_tree, (rfl : check case_1_0_1_0_tree (initial 1 0 1 0) = true)⟩

private def case_1_0_1_1_tree : Trace := (.clash 39 0 13 26)
theorem case_1_0_1_1 : Certified 1 0 1 1 :=
  ⟨case_1_0_1_1_tree, (rfl : check case_1_0_1_1_tree (initial 1 0 1 1) = true)⟩

private def case_1_0_1_2_tree : Trace := (.clash 0 26 13 13)
theorem case_1_0_1_2 : Certified 1 0 1 2 :=
  ⟨case_1_0_1_2_tree, (rfl : check case_1_0_1_2_tree (initial 1 0 1 2) = true)⟩

private def case_1_0_1_3_tree : Trace := (.clash 39 0 13 26)
theorem case_1_0_1_3 : Certified 1 0 1 3 :=
  ⟨case_1_0_1_3_tree, (rfl : check case_1_0_1_3_tree (initial 1 0 1 3) = true)⟩

private def case_1_0_2_0_tree : Trace := (.mark 0 11 (.mark 27 26 (.sb 12 (.sb 13 (.mark 14 0 (.sb 25 (.sb 24 (.sa 16 (.sa 38 (.sa 15 (.sa 1 .done (.clash 27 0 1 26)) (.clash 0 26 15 11)) (.clash 27 11 38 0)) (.clash 27 0 16 11)) (.clash 27 11 14 24)) (.clash 14 11 0 25))) (.clash 27 0 14 13)) (.clash 0 26 14 12))))
theorem case_1_0_2_0 : Certified 1 0 2 0 :=
  ⟨case_1_0_2_0_tree, (rfl : check case_1_0_2_0_tree (initial 1 0 2 0) = true)⟩

private def case_1_0_2_1_tree : Trace := (.clash 0 26 14 12)
theorem case_1_0_2_1 : Certified 1 0 2 1 :=
  ⟨case_1_0_2_1_tree, (rfl : check case_1_0_2_1_tree (initial 1 0 2 1) = true)⟩

private def case_1_0_2_2_tree : Trace := (.mark 27 26 (.clash 27 0 14 13))
theorem case_1_0_2_2 : Certified 1 0 2 2 :=
  ⟨case_1_0_2_2_tree, (rfl : check case_1_0_2_2_tree (initial 1 0 2 2) = true)⟩

private def case_1_0_3_0_tree : Trace := (.clash 0 26 15 11)
theorem case_1_0_3_0 : Certified 1 0 3 0 :=
  ⟨case_1_0_3_0_tree, (rfl : check case_1_0_3_0_tree (initial 1 0 3 0) = true)⟩

private def case_1_0_3_1_tree : Trace := (.clash 39 0 27 12)
theorem case_1_0_3_1 : Certified 1 0 3 1 :=
  ⟨case_1_0_3_1_tree, (rfl : check case_1_0_3_1_tree (initial 1 0 3 1) = true)⟩

private def case_1_0_4_0_tree : Trace := (.mark 0 11 (.mark 16 0 (.clash 16 11 27 0)))
theorem case_1_0_4_0 : Certified 1 0 4 0 :=
  ⟨case_1_0_4_0_tree, (rfl : check case_1_0_4_0_tree (initial 1 0 4 0) = true)⟩

private def case_1_1_0_1_tree : Trace := (.clash 0 26 26 0)
theorem case_1_1_0_1 : Certified 1 1 0 1 :=
  ⟨case_1_1_0_1_tree, (rfl : check case_1_1_0_1_tree (initial 1 1 0 1) = true)⟩

private def case_1_1_0_2_tree : Trace := (.clash 0 26 26 0)
theorem case_1_1_0_2 : Certified 1 1 0 2 :=
  ⟨case_1_1_0_2_tree, (rfl : check case_1_1_0_2_tree (initial 1 1 0 2) = true)⟩

private def case_1_1_0_3_tree : Trace := (.clash 0 26 12 14)
theorem case_1_1_0_3 : Certified 1 1 0 3 :=
  ⟨case_1_1_0_3_tree, (rfl : check case_1_1_0_3_tree (initial 1 1 0 3) = true)⟩

private def case_1_1_0_4_tree : Trace := (.clash 0 26 26 0)
theorem case_1_1_0_4 : Certified 1 1 0 4 :=
  ⟨case_1_1_0_4_tree, (rfl : check case_1_1_0_4_tree (initial 1 1 0 4) = true)⟩

private def case_1_1_1_1_tree : Trace := (.clash 0 26 26 0)
theorem case_1_1_1_1 : Certified 1 1 1 1 :=
  ⟨case_1_1_1_1_tree, (rfl : check case_1_1_1_1_tree (initial 1 1 1 1) = true)⟩

private def case_1_1_1_2_tree : Trace := (.clash 0 26 13 13)
theorem case_1_1_1_2 : Certified 1 1 1 2 :=
  ⟨case_1_1_1_2_tree, (rfl : check case_1_1_1_2_tree (initial 1 1 1 2) = true)⟩

private def case_1_1_1_3_tree : Trace := (.clash 0 26 26 0)
theorem case_1_1_1_3 : Certified 1 1 1 3 :=
  ⟨case_1_1_1_3_tree, (rfl : check case_1_1_1_3_tree (initial 1 1 1 3) = true)⟩

private def case_1_1_2_1_tree : Trace := (.clash 0 26 14 12)
theorem case_1_1_2_1 : Certified 1 1 2 1 :=
  ⟨case_1_1_2_1_tree, (rfl : check case_1_1_2_1_tree (initial 1 1 2 1) = true)⟩

private def case_1_1_2_2_tree : Trace := (.clash 0 26 26 0)
theorem case_1_1_2_2 : Certified 1 1 2 2 :=
  ⟨case_1_1_2_2_tree, (rfl : check case_1_1_2_2_tree (initial 1 1 2 2) = true)⟩

private def case_1_1_3_1_tree : Trace := (.clash 0 26 26 0)
theorem case_1_1_3_1 : Certified 1 1 3 1 :=
  ⟨case_1_1_3_1_tree, (rfl : check case_1_1_3_1_tree (initial 1 1 3 1) = true)⟩

private def case_1_2_0_2_tree : Trace := (.mark 12 0 (.clash 12 26 25 13))
theorem case_1_2_0_2 : Certified 1 2 0 2 :=
  ⟨case_1_2_0_2_tree, (rfl : check case_1_2_0_2_tree (initial 1 2 0 2) = true)⟩

private def case_1_2_0_3_tree : Trace := (.clash 0 26 12 14)
theorem case_1_2_0_3 : Certified 1 2 0 3 :=
  ⟨case_1_2_0_3_tree, (rfl : check case_1_2_0_3_tree (initial 1 2 0 3) = true)⟩

private def case_1_2_0_4_tree : Trace := (.mark 12 0 (.mark 39 15 (.sb 14 (.sb 13 (.mark 25 26 (.sb 1 (.sb 2 (.sa 38 (.sa 24 (.sa 23 (.sa 1 .done (.clash 12 15 1 26)) (.clash 12 26 23 15)) (.clash 39 0 24 15)) (.clash 12 26 38 0)) (.clash 12 15 25 2)) (.clash 0 26 25 1))) (.clash 12 26 25 13)) (.clash 0 26 12 14))))
theorem case_1_2_0_4 : Certified 1 2 0 4 :=
  ⟨case_1_2_0_4_tree, (rfl : check case_1_2_0_4_tree (initial 1 2 0 4) = true)⟩

private def case_1_2_1_2_tree : Trace := (.clash 0 26 13 13)
theorem case_1_2_1_2 : Certified 1 2 1 2 :=
  ⟨case_1_2_1_2_tree, (rfl : check case_1_2_1_2_tree (initial 1 2 1 2) = true)⟩

private def case_1_2_1_3_tree : Trace := (.clash 39 0 13 26)
theorem case_1_2_1_3 : Certified 1 2 1 3 :=
  ⟨case_1_2_1_3_tree, (rfl : check case_1_2_1_3_tree (initial 1 2 1 3) = true)⟩

private def case_1_2_2_2_tree : Trace := (.mark 0 13 (.sb 25 (.sb 1 (.sb 24 (.mark 25 0 (.sa 38 (.mark 14 26 (.sa 1 (.sb 2 .done (.clash 14 13 25 2)) (.clash 14 0 1 13))) (.clash 25 13 38 0))) (.mark 0 24 (.mark 25 24 (.clash 25 13 14 24)))) (.clash 0 26 25 1)) (.clash 39 0 14 25)))
theorem case_1_2_2_2 : Certified 1 2 2 2 :=
  ⟨case_1_2_2_2_tree, (rfl : check case_1_2_2_2_tree (initial 1 2 2 2) = true)⟩

private def case_1_3_0_3_tree : Trace := (.clash 0 26 12 14)
theorem case_1_3_0_3 : Certified 1 3 0 3 :=
  ⟨case_1_3_0_3_tree, (rfl : check case_1_3_0_3_tree (initial 1 3 0 3) = true)⟩

private def case_1_3_0_4_tree : Trace := (.clash 39 0 24 15)
theorem case_1_3_0_4 : Certified 1 3 0 4 :=
  ⟨case_1_3_0_4_tree, (rfl : check case_1_3_0_4_tree (initial 1 3 0 4) = true)⟩

private def case_1_3_1_3_tree : Trace := (.clash 39 0 13 26)
theorem case_1_3_1_3 : Certified 1 3 1 3 :=
  ⟨case_1_3_1_3_tree, (rfl : check case_1_3_1_3_tree (initial 1 3 1 3) = true)⟩

private def case_1_4_0_4_tree : Trace := (.mark 12 0 (.clash 12 26 23 15))
theorem case_1_4_0_4 : Certified 1 4 0 4 :=
  ⟨case_1_4_0_4_tree, (rfl : check case_1_4_0_4_tree (initial 1 4 0 4) = true)⟩

end Green28R12
