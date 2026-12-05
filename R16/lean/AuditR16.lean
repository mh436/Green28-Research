import SupportSixteen
import FirstTen
import CornerEquality
import SharpCorners
import PositiveControl

#check Green28R16.two_class_contradiction
#check Green28R16.coeff_two_cells
#check Green28R16.two_actual_classes
#check Green28R16.support_shift
#check Green28R16.card_support_shift
#check Green28R16.reduce_normalized
#check Green28R16.position
#check Green28R16.rankOf
#check Green28R16.Grid
#check Green28R16.position_mem
#check Green28R16.position_strict
#check Green28R16.rankOf_lt
#check Green28R16.position_rank
#check Green28R16.rankOf_strict
#check Green28R16.position_initial
#check Green28R16.position_terminal
#check Green28R16.gridOf
#check Green28R16.Grid.minRows
#check Green28R16.Grid.minCols
#check Green28R16.Grid.chain
#check Green28R16.Grid.size_bound
#check Green28R16.fair_of_grids
#check Green28R16.Grid.unit_chain_bound
#check Green28R16.Grid.first_contact
#check Green28R16.Grid.cross
#check Green28R16.Grid.last_contact
#check Green28R16.Grid.rank_above
#check Green28R16.Grid.rank_window
#check Green28R16.Grid.packing
#check Green28R16.equal_of_rank
#check Green28R16.level_lo
#check Green28R16.level_hi
#check Green28R16.equal_level
#check Green28R16.equal_from_levels
#check Green28R16.level_step
#check Green28R16.level_nest
#check Green28R16.Grid.two_extra
#check Green28R16.Grid.three_extra
#check Green28R16.sharp_corner_sets
#check Green28R16.below
#check Green28R16.below_at
#check Green28R16.excluded
#check Green28R16.only_from_excluded
#check Green28R16.missing_partner
#check Green28R16.forward_classes
#check Green28R16.reversed_classes
#check Green28R16.swapped_impossible
#check Green28R16.four_by_four_control
#check Green28R16.three_by_three
#check Green28R16.direct_sum_product
#check Green28R16.shifted_binary_example
#check Green28R16.fair_of_support_card_le_ten
#check Green28R16.fair_of_support_card_le_sixteen
#check Green28R16.Case03x04K16.closed
#check Green28R16.Case03x05K16.closed
#check Green28R16.Case03x06K16.closed
#check Green28R16.Case03x07K16.closed
#check Green28R16.Case03x08K16.closed
#check Green28R16.Case03x09K16.closed
#check Green28R16.Case03x10K16.closed
#check Green28R16.Case03x11K16.closed
#check Green28R16.Case03x12K16.closed
#check Green28R16.Case04x04K16.closed
#check Green28R16.Case04x05K16.closed
#check Green28R16.Case04x06K16.closed
#check Green28R16.Case04x07K16.closed
#check Green28R16.Case04x08K16.closed
#check Green28R16.Case04x09K16.closed
#check Green28R16.Case04x10K16.closed
#check Green28R16.Case04x11K16.closed
#check Green28R16.Case05x05K16.closed
#check Green28R16.Case05x06K16.closed
#check Green28R16.Case05x07K16.closed
#check Green28R16.Case05x08K16.closed
#check Green28R16.Case05x09K16.closed
#check Green28R16.Case05x10K16.closed
#check Green28R16.Case06x06K16.closed
#check Green28R16.Case06x07K16.closed
#check Green28R16.Case06x08K16.closed
#check Green28R16.Case06x09K16.closed
#check Green28R16.Case07x07K16.closed
#check Green28R16.Case07x08K16.closed
#check Green28.Fair
#check Green28.Binary
#check Green28.binary_cofactor
#check Green28R03.unit_pair_unique
#check Green28R03.coeff_single_pair
#check Green28R06.strip_trailing
#check Green28R06.shifted_binary

#print axioms Green28R16.two_class_contradiction
#print axioms Green28R16.coeff_two_cells
#print axioms Green28R16.two_actual_classes
#print axioms Green28R16.support_shift
#print axioms Green28R16.card_support_shift
#print axioms Green28R16.reduce_normalized
#print axioms Green28R16.position
#print axioms Green28R16.rankOf
#print axioms Green28R16.Grid
#print axioms Green28R16.position_mem
#print axioms Green28R16.position_strict
#print axioms Green28R16.rankOf_lt
#print axioms Green28R16.position_rank
#print axioms Green28R16.rankOf_strict
#print axioms Green28R16.position_initial
#print axioms Green28R16.position_terminal
#print axioms Green28R16.gridOf
#print axioms Green28R16.Grid.minRows
#print axioms Green28R16.Grid.minCols
#print axioms Green28R16.Grid.chain
#print axioms Green28R16.Grid.size_bound
#print axioms Green28R16.fair_of_grids
#print axioms Green28R16.Grid.unit_chain_bound
#print axioms Green28R16.Grid.first_contact
#print axioms Green28R16.Grid.cross
#print axioms Green28R16.Grid.last_contact
#print axioms Green28R16.Grid.rank_above
#print axioms Green28R16.Grid.rank_window
#print axioms Green28R16.Grid.packing
#print axioms Green28R16.equal_of_rank
#print axioms Green28R16.level_lo
#print axioms Green28R16.level_hi
#print axioms Green28R16.equal_level
#print axioms Green28R16.equal_from_levels
#print axioms Green28R16.level_step
#print axioms Green28R16.level_nest
#print axioms Green28R16.Grid.two_extra
#print axioms Green28R16.Grid.three_extra
#print axioms Green28R16.sharp_corner_sets
#print axioms Green28R16.below
#print axioms Green28R16.below_at
#print axioms Green28R16.excluded
#print axioms Green28R16.only_from_excluded
#print axioms Green28R16.missing_partner
#print axioms Green28R16.forward_classes
#print axioms Green28R16.reversed_classes
#print axioms Green28R16.swapped_impossible
#print axioms Green28R16.four_by_four_control
#print axioms Green28R16.three_by_three
#print axioms Green28R16.direct_sum_product
#print axioms Green28R16.shifted_binary_example
#print axioms Green28R16.fair_of_support_card_le_ten
#print axioms Green28R16.fair_of_support_card_le_sixteen
#print axioms Green28R16.Case03x04K16.closed
#print axioms Green28R16.Case03x05K16.closed
#print axioms Green28R16.Case03x06K16.closed
#print axioms Green28R16.Case03x07K16.closed
#print axioms Green28R16.Case03x08K16.closed
#print axioms Green28R16.Case03x09K16.closed
#print axioms Green28R16.Case03x10K16.closed
#print axioms Green28R16.Case03x11K16.closed
#print axioms Green28R16.Case03x12K16.closed
#print axioms Green28R16.Case04x04K16.closed
#print axioms Green28R16.Case04x05K16.closed
#print axioms Green28R16.Case04x06K16.closed
#print axioms Green28R16.Case04x07K16.closed
#print axioms Green28R16.Case04x08K16.closed
#print axioms Green28R16.Case04x09K16.closed
#print axioms Green28R16.Case04x10K16.closed
#print axioms Green28R16.Case04x11K16.closed
#print axioms Green28R16.Case05x05K16.closed
#print axioms Green28R16.Case05x06K16.closed
#print axioms Green28R16.Case05x07K16.closed
#print axioms Green28R16.Case05x08K16.closed
#print axioms Green28R16.Case05x09K16.closed
#print axioms Green28R16.Case05x10K16.closed
#print axioms Green28R16.Case06x06K16.closed
#print axioms Green28R16.Case06x07K16.closed
#print axioms Green28R16.Case06x08K16.closed
#print axioms Green28R16.Case06x09K16.closed
#print axioms Green28R16.Case07x07K16.closed
#print axioms Green28R16.Case07x08K16.closed
#print axioms Green28.Fair
#print axioms Green28.Binary
#print axioms Green28.binary_cofactor
#print axioms Green28R03.unit_pair_unique
#print axioms Green28R03.coeff_single_pair
#print axioms Green28R06.strip_trailing
#print axioms Green28R06.shifted_binary
