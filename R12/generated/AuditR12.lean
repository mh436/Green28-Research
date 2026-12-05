import ShortShape
import TouchingWindow

open Green28R12

example : check (.gap 0 11) (initial 5 0 0 0) = false := rfl
example : check .done (initial 5 0 0 0) = false := rfl

#check Green28R12.check_sound
#check Green28R12.mem_initial_a
#check Green28R12.mem_initial_b
#check Green28R12.Table.single_sums
#check Green28R12.binary_of_single_sums
#check Green28R12.geometry_realises
#check Green28R12.geometry_single_sums
#check Green28R12.fifth_central_single_sums
#check Green28R12.fifth_central
#check Green28R12.fifth_remaining_support
#check Green28R12.front_window_exact
#check Green28R12.reflected_window_exact
#check Green28R12.window_unit_contact
#check Green28R12.short_root
#check Green28R12.fifth_central_trinomial
#check Green28R12.certified_all
#print axioms Green28R12.check_sound
#print axioms Green28R12.mem_initial_a
#print axioms Green28R12.mem_initial_b
#print axioms Green28R12.Table.single_sums
#print axioms Green28R12.binary_of_single_sums
#print axioms Green28R12.geometry_realises
#print axioms Green28R12.geometry_single_sums
#print axioms Green28R12.fifth_central_single_sums
#print axioms Green28R12.fifth_central
#print axioms Green28R12.fifth_remaining_support
#print axioms Green28R12.front_window_exact
#print axioms Green28R12.reflected_window_exact
#print axioms Green28R12.window_unit_contact
#print axioms Green28R12.short_root
#print axioms Green28R12.fifth_central_trinomial
#print axioms Green28R12.certified_all
#print axioms Green28R12.case_0_1_1_1
#print axioms Green28R12.case_0_1_1_2
#print axioms Green28R12.case_0_1_1_3
#print axioms Green28R12.case_0_1_1_4
#print axioms Green28R12.case_0_1_2_1
#print axioms Green28R12.case_0_1_2_2
#print axioms Green28R12.case_0_1_2_3
#print axioms Green28R12.case_0_1_3_1
#print axioms Green28R12.case_0_1_3_2
#print axioms Green28R12.case_0_1_4_1
#print axioms Green28R12.case_0_2_1_2
#print axioms Green28R12.case_0_2_1_3
#print axioms Green28R12.case_0_2_1_4
#print axioms Green28R12.case_0_2_2_2
#print axioms Green28R12.case_0_2_2_3
#print axioms Green28R12.case_0_2_3_2
#print axioms Green28R12.case_0_3_1_3
#print axioms Green28R12.case_0_3_1_4
#print axioms Green28R12.case_0_3_2_3
#print axioms Green28R12.case_0_4_1_4
#print axioms Green28R12.case_1_0_0_0
#print axioms Green28R12.case_1_0_0_1
#print axioms Green28R12.case_1_0_0_2
#print axioms Green28R12.case_1_0_0_3
#print axioms Green28R12.case_1_0_0_4
#print axioms Green28R12.case_1_0_1_0
#print axioms Green28R12.case_1_0_1_1
#print axioms Green28R12.case_1_0_1_2
#print axioms Green28R12.case_1_0_1_3
#print axioms Green28R12.case_1_0_2_0
#print axioms Green28R12.case_1_0_2_1
#print axioms Green28R12.case_1_0_2_2
#print axioms Green28R12.case_1_0_3_0
#print axioms Green28R12.case_1_0_3_1
#print axioms Green28R12.case_1_0_4_0
#print axioms Green28R12.case_1_1_0_1
#print axioms Green28R12.case_1_1_0_2
#print axioms Green28R12.case_1_1_0_3
#print axioms Green28R12.case_1_1_0_4
#print axioms Green28R12.case_1_1_1_1
#print axioms Green28R12.case_1_1_1_2
#print axioms Green28R12.case_1_1_1_3
#print axioms Green28R12.case_1_1_2_1
#print axioms Green28R12.case_1_1_2_2
#print axioms Green28R12.case_1_1_3_1
#print axioms Green28R12.case_1_2_0_2
#print axioms Green28R12.case_1_2_0_3
#print axioms Green28R12.case_1_2_0_4
#print axioms Green28R12.case_1_2_1_2
#print axioms Green28R12.case_1_2_1_3
#print axioms Green28R12.case_1_2_2_2
#print axioms Green28R12.case_1_3_0_3
#print axioms Green28R12.case_1_3_0_4
#print axioms Green28R12.case_1_3_1_3
#print axioms Green28R12.case_1_4_0_4
#print axioms Green28R12.case_2_0_0_0
#print axioms Green28R12.case_2_0_0_1
#print axioms Green28R12.case_2_0_0_2
#print axioms Green28R12.case_2_0_0_3
#print axioms Green28R12.case_2_0_1_0
#print axioms Green28R12.case_2_0_1_1
#print axioms Green28R12.case_2_0_1_2
#print axioms Green28R12.case_2_0_2_0
#print axioms Green28R12.case_2_0_2_1
#print axioms Green28R12.case_2_0_3_0
#print axioms Green28R12.case_2_1_0_1
#print axioms Green28R12.case_2_1_0_2
#print axioms Green28R12.case_2_1_0_3
#print axioms Green28R12.case_2_1_1_1
#print axioms Green28R12.case_2_1_1_2
#print axioms Green28R12.case_2_1_2_1
#print axioms Green28R12.case_2_2_0_2
#print axioms Green28R12.case_2_2_0_3
#print axioms Green28R12.case_2_2_1_2
#print axioms Green28R12.case_2_3_0_3
#print axioms Green28R12.case_3_0_0_0
#print axioms Green28R12.case_3_0_0_1
#print axioms Green28R12.case_3_0_0_2
#print axioms Green28R12.case_3_0_1_0
#print axioms Green28R12.case_3_0_1_1
#print axioms Green28R12.case_3_0_2_0
#print axioms Green28R12.case_3_1_0_1
#print axioms Green28R12.case_3_1_0_2
#print axioms Green28R12.case_3_1_1_1
#print axioms Green28R12.case_3_2_0_2
#print axioms Green28R12.case_4_0_0_0
#print axioms Green28R12.case_4_0_0_1
#print axioms Green28R12.case_4_0_1_0
#print axioms Green28R12.case_4_1_0_1
#print axioms Green28R12.case_5_0_0_0
