import CentralCheck

namespace Green28R12
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000

private def case_4_0_0_0_tree : Trace := (.mark 0 11 (.sb 12 (.sa 16 (.sa 38 (.sa 4 (.mark 15 0 (.clash 15 23 27 11)) (.mark 4 0 (.clash 4 11 15 0))) (.mark 38 11 (.clash 38 0 15 23))) (.mark 16 0 (.clash 16 11 27 0))) (.mark 42 12 (.sa 16 (.sa 41 (.sa 1 (.sa 39 (.mark 27 12 (.clash 27 0 15 12)) (.mark 39 23 (.clash 39 0 27 12))) (.clash 0 12 1 11)) (.clash 42 11 41 12)) (.gap 16 12)))))
theorem case_4_0_0_0 : Certified 4 0 0 0 :=
  ⟨case_4_0_0_0_tree, (rfl : check case_4_0_0_0_tree (initial 4 0 0 0) = true)⟩

private def case_4_0_0_1_tree : Trace := (.mark 42 12 (.sb 11 (.sa 38 (.mark 27 23 (.clash 27 0 15 12)) (.mark 38 23 (.clash 38 0 15 23))) (.mark 0 11 (.sa 26 (.sa 41 (.sa 1 (.sa 39 (.mark 27 12 (.clash 27 0 15 12)) (.mark 39 23 (.clash 39 0 27 12))) (.clash 0 12 1 11)) (.clash 42 11 41 12)) (.gap 26 11)))))
theorem case_4_0_0_1 : Certified 4 0 0 1 :=
  ⟨case_4_0_0_1_tree, (rfl : check case_4_0_0_1_tree (initial 4 0 0 1) = true)⟩

private def case_4_0_1_0_tree : Trace := (.mark 0 11 (.mark 16 0 (.clash 16 11 27 0)))
theorem case_4_0_1_0 : Certified 4 0 1 0 :=
  ⟨case_4_0_1_0_tree, (rfl : check case_4_0_1_0_tree (initial 4 0 1 0) = true)⟩

private def case_4_1_0_1_tree : Trace := (.mark 0 12 (.mark 26 23 (.clash 26 12 15 23)))
theorem case_4_1_0_1 : Certified 4 1 0 1 :=
  ⟨case_4_1_0_1_tree, (rfl : check case_4_1_0_1_tree (initial 4 1 0 1) = true)⟩

end Green28R12
