import CrossingFamily
import EndArithmetic
import EndCover
import EqualEdge
import FifthLarge
import FiveEnd
import LargeOffsets
import OffsetOne
import OffsetTwo
import RowsOne
import RowsTwo
import RowsZero
import TwoDigits

open private occupied_pair from CrossingFamily
open private top_of_set from CrossingFamily
open private width_of_last from CrossingFamily
open private equal_from_far from EqualEdge
open private no_second_residual from LargeOffsets
open private balanced_high from OffsetOne
open private reverse_digits_of_frac from TwoDigits

#check Green28R13.Examples.ofSet
#check Green28R13.Examples.ofSet_coeff
#check Green28R13.Examples.ofSet_occupied
#check Green28R13.Examples.leftSites
#check Green28R13.Examples.rightSites
#check Green28R13.Examples.leftPoly
#check Green28R13.Examples.rightPoly
#check Green28R13.Examples.family_unique
#check Green28R13.Examples.family_unit
#check occupied_pair
#check top_of_set
#check Green28R13.Examples.family_ends
#check width_of_last
#check Green28R13.Examples.family_widths
#check Green28R13.Examples.six_contact
#check Green28R13.second_frac_of_first
#check Green28R13.reverse_index
#check Green28R13.high_one
#check Green28R13.no_pair_at_top
#check Green28R13.Weight
#check Green28R13.weight_bit
#check Green28R13.weight_mul
#check Green28R13.weight_add
#check Green28R13.subtract_weight
#check Green28R13.Ends
#check Green28R13.Ends.degree
#check Green28R13.Ends.norm
#check Green28R13.Ends.flip
#check Green28R13.Ends.top
#check Green28R13.rect
#check Green28R13.rect_bits
#check Green28R13.rect_nonneg
#check Green28R13.rect_zero_unit
#check Green28R13.rect_low
#check Green28R13.rect_edge
#check Green28R13.linear_high
#check Green28R13.join_ends
#check Green28R13.coeff_on
#check Green28R13.equal_rectangle
#check equal_from_far
#check Green28R13.equal_from_either
#check Green28R13.equal_four_one
#check Green28R13.equal_two_three
#check Green28R13.fifth_with_ends
#check Green28R13.fifth_large_deficit
#check Green28R13.fifth_remaining
#check Green28R13.equal_zero_five
#check no_second_residual
#check Green28R13.large_offsets
#check Green28R13.one_quartic
#check Green28R13.one_cubic
#check balanced_high
#check Green28R13.one_balanced
#check Green28R13.two_cubic
#check Green28R13.two_quadratic
#check Green28R13.Rows.row14_5_full
#check Green28R13.Rows.row14_5_rectangle
#check Green28R13.Rows.row14_5_mix
#check Green28R13.Rows.row14_6_full
#check Green28R13.Rows.row10_2_full
#check Green28R13.Rows.row13_3_full
#check Green28R13.Rows.row13_3_rectangle
#check Green28R13.Rows.row13_3_mix
#check Green28R13.Rows.row12_2_full
#check Green28R13.Rows.row12_2_rectangle
#check Green28R13.Rows.row12_2_mix
#check Green28R13.Rows.row12_3_full
#check Green28R13.Rows.row12_3_rectangle
#check Green28R13.Rows.row12_3_mix
#check Green28R13.Rows.row23_4_full
#check Green28R13.Rows.row23_4_rectangle
#check Green28R13.Rows.row23_4_mix
#check Green28R13.Rows.row23_5_full
#check Green28R13.Rows.row23_5_rectangle
#check Green28R13.Rows.row23_5_mix
#check Green28R13.Rows.row22_2_full
#check Green28R13.Rows.row22_2_rectangle
#check Green28R13.Rows.row22_2_mix
#check Green28R13.Rows.row22_4_full
#check Green28R13.Rows.row22_4_rectangle
#check Green28R13.Rows.row22_4_mix
#check Green28R13.Rows.row02_4_full
#check Green28R13.Rows.row00_1_full
#check Green28R13.Rows.row00_2_full
#check Green28R13.Rows.row00_3_full
#check Green28R13.Rows.row00_4_full
#check Green28R13.Frac
#check Green28R13.frac_of_nonbit
#check Green28R13.frac_nonbit
#check Green28R13.complementary_frac
#check Green28R13.positive_times_frac
#check Green28R13.subtract_bit
#check Green28R13.first_sum
#check Green28R13.second_sum
#check Green28R13.kill_pair
#check Green28R13.opposite_hole
#check Green28R13.swap_normalized
#check Green28R13.reverse_invol
#check reverse_digits_of_frac
#check Green28R13.two_digit_end

#print axioms Green28R13.Examples.ofSet
#print axioms Green28R13.Examples.ofSet_coeff
#print axioms Green28R13.Examples.ofSet_occupied
#print axioms Green28R13.Examples.leftSites
#print axioms Green28R13.Examples.rightSites
#print axioms Green28R13.Examples.leftPoly
#print axioms Green28R13.Examples.rightPoly
#print axioms Green28R13.Examples.family_unique
#print axioms Green28R13.Examples.family_unit
#print axioms occupied_pair
#print axioms top_of_set
#print axioms Green28R13.Examples.family_ends
#print axioms width_of_last
#print axioms Green28R13.Examples.family_widths
#print axioms Green28R13.Examples.six_contact
#print axioms Green28R13.second_frac_of_first
#print axioms Green28R13.reverse_index
#print axioms Green28R13.high_one
#print axioms Green28R13.no_pair_at_top
#print axioms Green28R13.Weight
#print axioms Green28R13.weight_bit
#print axioms Green28R13.weight_mul
#print axioms Green28R13.weight_add
#print axioms Green28R13.subtract_weight
#print axioms Green28R13.Ends
#print axioms Green28R13.Ends.degree
#print axioms Green28R13.Ends.norm
#print axioms Green28R13.Ends.flip
#print axioms Green28R13.Ends.top
#print axioms Green28R13.rect
#print axioms Green28R13.rect_bits
#print axioms Green28R13.rect_nonneg
#print axioms Green28R13.rect_zero_unit
#print axioms Green28R13.rect_low
#print axioms Green28R13.rect_edge
#print axioms Green28R13.linear_high
#print axioms Green28R13.join_ends
#print axioms Green28R13.coeff_on
#print axioms Green28R13.equal_rectangle
#print axioms equal_from_far
#print axioms Green28R13.equal_from_either
#print axioms Green28R13.equal_four_one
#print axioms Green28R13.equal_two_three
#print axioms Green28R13.fifth_with_ends
#print axioms Green28R13.fifth_large_deficit
#print axioms Green28R13.fifth_remaining
#print axioms Green28R13.equal_zero_five
#print axioms no_second_residual
#print axioms Green28R13.large_offsets
#print axioms Green28R13.one_quartic
#print axioms Green28R13.one_cubic
#print axioms balanced_high
#print axioms Green28R13.one_balanced
#print axioms Green28R13.two_cubic
#print axioms Green28R13.two_quadratic
#print axioms Green28R13.Rows.row14_5_full
#print axioms Green28R13.Rows.row14_5_rectangle
#print axioms Green28R13.Rows.row14_5_mix
#print axioms Green28R13.Rows.row14_6_full
#print axioms Green28R13.Rows.row10_2_full
#print axioms Green28R13.Rows.row13_3_full
#print axioms Green28R13.Rows.row13_3_rectangle
#print axioms Green28R13.Rows.row13_3_mix
#print axioms Green28R13.Rows.row12_2_full
#print axioms Green28R13.Rows.row12_2_rectangle
#print axioms Green28R13.Rows.row12_2_mix
#print axioms Green28R13.Rows.row12_3_full
#print axioms Green28R13.Rows.row12_3_rectangle
#print axioms Green28R13.Rows.row12_3_mix
#print axioms Green28R13.Rows.row23_4_full
#print axioms Green28R13.Rows.row23_4_rectangle
#print axioms Green28R13.Rows.row23_4_mix
#print axioms Green28R13.Rows.row23_5_full
#print axioms Green28R13.Rows.row23_5_rectangle
#print axioms Green28R13.Rows.row23_5_mix
#print axioms Green28R13.Rows.row22_2_full
#print axioms Green28R13.Rows.row22_2_rectangle
#print axioms Green28R13.Rows.row22_2_mix
#print axioms Green28R13.Rows.row22_4_full
#print axioms Green28R13.Rows.row22_4_rectangle
#print axioms Green28R13.Rows.row22_4_mix
#print axioms Green28R13.Rows.row02_4_full
#print axioms Green28R13.Rows.row00_1_full
#print axioms Green28R13.Rows.row00_2_full
#print axioms Green28R13.Rows.row00_3_full
#print axioms Green28R13.Rows.row00_4_full
#print axioms Green28R13.Frac
#print axioms Green28R13.frac_of_nonbit
#print axioms Green28R13.frac_nonbit
#print axioms Green28R13.complementary_frac
#print axioms Green28R13.positive_times_frac
#print axioms Green28R13.subtract_bit
#print axioms Green28R13.first_sum
#print axioms Green28R13.second_sum
#print axioms Green28R13.kill_pair
#print axioms Green28R13.opposite_hole
#print axioms Green28R13.swap_normalized
#print axioms Green28R13.reverse_invol
#print axioms reverse_digits_of_frac
#print axioms Green28R13.two_digit_end
