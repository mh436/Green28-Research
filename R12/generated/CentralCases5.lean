import CentralCheck

namespace Green28R12
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000

private def case_5_0_0_0_tree : Trace := (.mark 0 11 (.sa 38 (.mark 27 22 (.clash 27 0 16 11)) (.mark 38 22 (.clash 38 0 16 22))))
theorem case_5_0_0_0 : Certified 5 0 0 0 :=
  ⟨case_5_0_0_0_tree, (rfl : check case_5_0_0_0_tree (initial 5 0 0 0) = true)⟩

end Green28R12
