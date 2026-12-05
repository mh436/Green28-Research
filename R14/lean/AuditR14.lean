import ContactLong
import ContactSamples
import ContactShort
import DigitRecovery
import FifthBlocks
import FifthCrossing
import FifthEndpoints
import FourSections
import NarrowLayout
import ShortRecovery
import WindowContacts
import ZeroWindow

open private oriented from FifthBlocks
open private lower from FifthBlocks
open private frame_norm from WindowContacts
open private power_factor from ZeroWindow

#check Green28R14.Layout.tails
#check Green28R14.Layout.close_from_short
#check Green28R14.long_contact
#check Green28R14.Samples.d
#check Green28R14.Samples.L
#check Green28R14.Samples.M
#check Green28R14.Samples.b
#check Green28R14.Samples.Sites
#check Green28R14.Samples.Sites.realize
#check Green28R14.Samples.longA
#check Green28R14.Samples.longB
#check Green28R14.Samples.doubleA
#check Green28R14.Samples.doubleB
#check Green28R14.Samples.emptyA
#check Green28R14.Samples.emptyB
#check Green28R14.Samples.sample_long
#check Green28R14.Samples.sample_double
#check Green28R14.Samples.sample_empty
#check Green28R14.constant_mul_bound
#check Green28R14.short_occupied_contact
#check Green28R14.short_empty_contact
#check Green28R14.sum_weight
#check Green28R14.coeff_weight
#check Green28R14.product_nn
#check Green28R14.read_left
#check Green28R14.read_right
#check Green28R14.shifted_weight
#check Green28R14.bit_times
#check Green28R14.positive_constant_unit
#check Green28R14.recover_long
#check Green28R14.CrossingRule
#check oriented
#check Green28R14.original_windows
#check lower
#check Green28R14.blocks_of_crossing_rule
#check Green28R14.fifth_two_blocks
#check Green28R14.fifth_two_blocks_k
#check Green28R14.narrow_front
#check Green28R14.fifth_narrow
#check Green28R14.fifth_crossing
#check Green28R14.at_eleven
#check Green28R14.double_at_eighteen
#check Green28R14.separated_bits
#check Green28R14.shift_bound
#check Green28R14.upper_shift_sum
#check Green28R14.four_sections
#check Green28R14.zero_degree_constant
#check Green28R14.expand_long
#check Green28R14.expand_short
#check Green28R14.coeff_down_nn
#check Green28R14.coeff_down_upper
#check Green28R14.pref
#check Green28R14.middle
#check Green28R14.Layout
#check Green28R14.narrow_layout
#check Green28R14.middle_coeff
#check Green28R14.middle_bound
#check Green28R14.Layout.long_split
#check Green28R14.Layout.short_split
#check Green28R14.Layout.pure
#check Green28R14.Layout.prefix_identity
#check Green28R14.fair_read
#check Green28R14.Layout.short_prefix
#check Green28R14.recover_short
#check Green28R14.Samples.edgeValues
#check frame_norm
#check Green28R14.Samples.long_window_changed
#check Green28R14.Samples.both_windows_changed
#check Green28R14.Samples.empty_window_agrees
#check power_factor
#check Green28R14.power_fair
#check Green28R14.endpointBlock
#check Green28R14.endpoint_data
#check Green28R14.endpoint_fair
#check Green28R14.zero_window_family

#print axioms Green28R14.Layout.tails
#print axioms Green28R14.Layout.close_from_short
#print axioms Green28R14.long_contact
#print axioms Green28R14.Samples.d
#print axioms Green28R14.Samples.L
#print axioms Green28R14.Samples.M
#print axioms Green28R14.Samples.b
#print axioms Green28R14.Samples.Sites
#print axioms Green28R14.Samples.Sites.realize
#print axioms Green28R14.Samples.longA
#print axioms Green28R14.Samples.longB
#print axioms Green28R14.Samples.doubleA
#print axioms Green28R14.Samples.doubleB
#print axioms Green28R14.Samples.emptyA
#print axioms Green28R14.Samples.emptyB
#print axioms Green28R14.Samples.sample_long
#print axioms Green28R14.Samples.sample_double
#print axioms Green28R14.Samples.sample_empty
#print axioms Green28R14.constant_mul_bound
#print axioms Green28R14.short_occupied_contact
#print axioms Green28R14.short_empty_contact
#print axioms Green28R14.sum_weight
#print axioms Green28R14.coeff_weight
#print axioms Green28R14.product_nn
#print axioms Green28R14.read_left
#print axioms Green28R14.read_right
#print axioms Green28R14.shifted_weight
#print axioms Green28R14.bit_times
#print axioms Green28R14.positive_constant_unit
#print axioms Green28R14.recover_long
#print axioms Green28R14.CrossingRule
#print axioms oriented
#print axioms Green28R14.original_windows
#print axioms lower
#print axioms Green28R14.blocks_of_crossing_rule
#print axioms Green28R14.fifth_two_blocks
#print axioms Green28R14.fifth_two_blocks_k
#print axioms Green28R14.narrow_front
#print axioms Green28R14.fifth_narrow
#print axioms Green28R14.fifth_crossing
#print axioms Green28R14.at_eleven
#print axioms Green28R14.double_at_eighteen
#print axioms Green28R14.separated_bits
#print axioms Green28R14.shift_bound
#print axioms Green28R14.upper_shift_sum
#print axioms Green28R14.four_sections
#print axioms Green28R14.zero_degree_constant
#print axioms Green28R14.expand_long
#print axioms Green28R14.expand_short
#print axioms Green28R14.coeff_down_nn
#print axioms Green28R14.coeff_down_upper
#print axioms Green28R14.pref
#print axioms Green28R14.middle
#print axioms Green28R14.Layout
#print axioms Green28R14.narrow_layout
#print axioms Green28R14.middle_coeff
#print axioms Green28R14.middle_bound
#print axioms Green28R14.Layout.long_split
#print axioms Green28R14.Layout.short_split
#print axioms Green28R14.Layout.pure
#print axioms Green28R14.Layout.prefix_identity
#print axioms Green28R14.fair_read
#print axioms Green28R14.Layout.short_prefix
#print axioms Green28R14.recover_short
#print axioms Green28R14.Samples.edgeValues
#print axioms frame_norm
#print axioms Green28R14.Samples.long_window_changed
#print axioms Green28R14.Samples.both_windows_changed
#print axioms Green28R14.Samples.empty_window_agrees
#print axioms power_factor
#print axioms Green28R14.power_fair
#print axioms Green28R14.endpointBlock
#print axioms Green28R14.endpoint_data
#print axioms Green28R14.endpoint_fair
#print axioms Green28R14.zero_window_family
