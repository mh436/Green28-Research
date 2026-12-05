import PrimeSeventeen
import InteriorSystem
import GoldenNorm
import QuadraticBounds
import ContactSigns
import CosetCounts

#check Green28R17.units
#check Green28R17.fracs
#check Green28R17.mem_units
#check Green28R17.mem_fracs
#check Green28R17.parts
#check Green28R17.parts_disjoint
#check Green28R17.eval_weights
#check Green28R17.binary_mass
#check Green28R17.fiber
#check Green28R17.mem_fiber
#check Green28R17.Single
#check Green28R17.fracs_reverse
#check Green28R17.fracs_shift
#check Green28R17.units_shift
#check Green28R17.split_lowest
#check Green28R17.Sub3
#check Green28R17.three_choices
#check Green28R17.half_four
#check Green28R17.unequal_four
#check Green28R17.PairChoice
#check Green28R17.three_interiors
#check Green28R17.single_fraction_six
#check Green28R17.single_fraction_constraints
#check Green28R17.weightValues
#check Green28R17.weightValues_shift
#check Green28R17.single_fraction_obstructions
#check Green28R17.InteriorSystem
#check Green28R17.single_fraction_seven_of_four
#check Green28R17.cofactor_in_subring
#check Green28R17.four_quadratic_candidates
#check Green28R17.double_contact_cap
#check Green28R17.double_contact_regular
#check Green28R17.mask_coeff
#check Green28R17.mask_product_count
#check Green28R17.unique_zero_card
#check Green28R17.overlap
#check Green28R17.folded_overlap
#check Green28R17.diameter_bound
#check Green28R17.normalized_diameter
#check Green28R17.diameter_at_short
#check Green28R17.trim_upper_strict
#check Green28R17.two_missing_targets
#check Green28R17.two_translates_lift
#check Green28R17.fair_from_folded_sizes
#check Green28R17.axis_upper
#check Green28R17.cross_sign_bound
#check Green28R17.triangle_sign
#check Green28R17.intMask
#check Green28R17.asReal
#check Green28R17.atWeight
#check Green28R17.golden_expansion
#check Green28R17.prime_fair_product
#check Green28R17.factors_of_seventeen
#check Green28R17.seventeen_sizes
#check Green28R17.fair_of_support_card_le_seventeen
#check Green28R17.seventeen_has_monomial_factor
#check Green28R17.Single.fraction
#check Green28R17.Single.positive
#check Green28R17.Single.below
#check Green28R17.Single.away
#check Green28R17.Single.decomposition
#check Green28R17.Single.read_class
#check Green28R17.Single.live
#check Green28R17.Single.contact_set
#check Green28R17.Single.equation
#check Green28R17.Single.groups_disjoint
#check Green28R17.Single.ends
#check Green28R17.Single.two_units
#check Green28R17.Single.axis_budget
#check Green28R17.Single.support_upper
#check Green28R17.Single.two_unit_small
#check Green28R17.Single.reflected
#check Green28R17.Single.first_weight
#check Green28R17.Single.last_weight
#check Green28R17.Single.least_unit_contact
#check Green28R17.Single.compensating
#check Green28R17.Single.unequal_weights
#check Green28R17.Single.inactive_ends
#check Green28R17.Single.off_diagonal
#check Green28R17.Single.at_least_five
#check Green28R17.Single.at_least_six
#check Green28R17.Single.distinct_count
#check Green28R17.Single.integer_weight_rows
#check Green28R17.Single.powers_in_weight_span
#check Green28R17.Single.no_common_step
#check Green28R17.Single.two_independent
#check Green28R17.Single.two_values_not_half
#check Green28R17.Single.golden_if_two
#check Green28R17.Single.integer_masks
#check Green28R17.Single.golden_norm
#check Green28R17.Single.golden_support_multiple
#check Green28R17.Single.at_least_three_values
#check Green28R17.Single.interior_system
#check Green28R17.Single.cofactor_coeff_in_ring
#check Green28R17.Single.weight_ring
#check Green28R17.Single.dependent_weights
#check Green28R16.Case03x04K17.closed
#check Green28R16.Case03x05K17.closed
#check Green28R16.Case03x06K17.closed
#check Green28R16.Case03x07K17.closed
#check Green28R16.Case03x08K17.closed
#check Green28R16.Case03x09K17.closed
#check Green28R16.Case03x10K17.closed
#check Green28R16.Case03x11K17.closed
#check Green28R16.Case03x12K17.closed
#check Green28R16.Case04x04K17.closed
#check Green28R16.Case04x05K17.closed
#check Green28R16.Case04x06K17.closed
#check Green28R16.Case04x07K17.closed
#check Green28R16.Case04x08K17.closed
#check Green28R16.Case04x09K17.closed
#check Green28R16.Case04x10K17.closed
#check Green28R16.Case04x11K17.closed
#check Green28R16.Case05x05K17.closed
#check Green28R16.Case05x06K17.closed
#check Green28R16.Case05x07K17.closed
#check Green28R16.Case05x08K17.closed
#check Green28R16.Case05x09K17.closed
#check Green28R16.Case06x06K17.closed
#check Green28R16.Case06x07K17.closed
#check Green28.Poly
#check Green28.Binary
#check Green28.Nonneg
#check Green28.Fair
#check Green28.binary_cofactor
#check Green28R06.Normalized
#check Green28R16.reduce_normalized
#check Green28R16.gridOf
#check Green28R16.Grid.three_extra
#check Green28R16.three_by_three
#check Green28R16.two_actual_classes
#check Green28R16.fair_of_support_card_le_sixteen

#print axioms Green28R17.units
#print axioms Green28R17.fracs
#print axioms Green28R17.mem_units
#print axioms Green28R17.mem_fracs
#print axioms Green28R17.parts
#print axioms Green28R17.parts_disjoint
#print axioms Green28R17.eval_weights
#print axioms Green28R17.binary_mass
#print axioms Green28R17.fiber
#print axioms Green28R17.mem_fiber
#print axioms Green28R17.Single
#print axioms Green28R17.fracs_reverse
#print axioms Green28R17.fracs_shift
#print axioms Green28R17.units_shift
#print axioms Green28R17.split_lowest
#print axioms Green28R17.Sub3
#print axioms Green28R17.three_choices
#print axioms Green28R17.half_four
#print axioms Green28R17.unequal_four
#print axioms Green28R17.PairChoice
#print axioms Green28R17.three_interiors
#print axioms Green28R17.single_fraction_six
#print axioms Green28R17.single_fraction_constraints
#print axioms Green28R17.weightValues
#print axioms Green28R17.weightValues_shift
#print axioms Green28R17.single_fraction_obstructions
#print axioms Green28R17.InteriorSystem
#print axioms Green28R17.single_fraction_seven_of_four
#print axioms Green28R17.cofactor_in_subring
#print axioms Green28R17.four_quadratic_candidates
#print axioms Green28R17.double_contact_cap
#print axioms Green28R17.double_contact_regular
#print axioms Green28R17.mask_coeff
#print axioms Green28R17.mask_product_count
#print axioms Green28R17.unique_zero_card
#print axioms Green28R17.overlap
#print axioms Green28R17.folded_overlap
#print axioms Green28R17.diameter_bound
#print axioms Green28R17.normalized_diameter
#print axioms Green28R17.diameter_at_short
#print axioms Green28R17.trim_upper_strict
#print axioms Green28R17.two_missing_targets
#print axioms Green28R17.two_translates_lift
#print axioms Green28R17.fair_from_folded_sizes
#print axioms Green28R17.axis_upper
#print axioms Green28R17.cross_sign_bound
#print axioms Green28R17.triangle_sign
#print axioms Green28R17.intMask
#print axioms Green28R17.asReal
#print axioms Green28R17.atWeight
#print axioms Green28R17.golden_expansion
#print axioms Green28R17.prime_fair_product
#print axioms Green28R17.factors_of_seventeen
#print axioms Green28R17.seventeen_sizes
#print axioms Green28R17.fair_of_support_card_le_seventeen
#print axioms Green28R17.seventeen_has_monomial_factor
#print axioms Green28R17.Single.fraction
#print axioms Green28R17.Single.positive
#print axioms Green28R17.Single.below
#print axioms Green28R17.Single.away
#print axioms Green28R17.Single.decomposition
#print axioms Green28R17.Single.read_class
#print axioms Green28R17.Single.live
#print axioms Green28R17.Single.contact_set
#print axioms Green28R17.Single.equation
#print axioms Green28R17.Single.groups_disjoint
#print axioms Green28R17.Single.ends
#print axioms Green28R17.Single.two_units
#print axioms Green28R17.Single.axis_budget
#print axioms Green28R17.Single.support_upper
#print axioms Green28R17.Single.two_unit_small
#print axioms Green28R17.Single.reflected
#print axioms Green28R17.Single.first_weight
#print axioms Green28R17.Single.last_weight
#print axioms Green28R17.Single.least_unit_contact
#print axioms Green28R17.Single.compensating
#print axioms Green28R17.Single.unequal_weights
#print axioms Green28R17.Single.inactive_ends
#print axioms Green28R17.Single.off_diagonal
#print axioms Green28R17.Single.at_least_five
#print axioms Green28R17.Single.at_least_six
#print axioms Green28R17.Single.distinct_count
#print axioms Green28R17.Single.integer_weight_rows
#print axioms Green28R17.Single.powers_in_weight_span
#print axioms Green28R17.Single.no_common_step
#print axioms Green28R17.Single.two_independent
#print axioms Green28R17.Single.two_values_not_half
#print axioms Green28R17.Single.golden_if_two
#print axioms Green28R17.Single.integer_masks
#print axioms Green28R17.Single.golden_norm
#print axioms Green28R17.Single.golden_support_multiple
#print axioms Green28R17.Single.at_least_three_values
#print axioms Green28R17.Single.interior_system
#print axioms Green28R17.Single.cofactor_coeff_in_ring
#print axioms Green28R17.Single.weight_ring
#print axioms Green28R17.Single.dependent_weights
#print axioms Green28R16.Case03x04K17.closed
#print axioms Green28R16.Case03x05K17.closed
#print axioms Green28R16.Case03x06K17.closed
#print axioms Green28R16.Case03x07K17.closed
#print axioms Green28R16.Case03x08K17.closed
#print axioms Green28R16.Case03x09K17.closed
#print axioms Green28R16.Case03x10K17.closed
#print axioms Green28R16.Case03x11K17.closed
#print axioms Green28R16.Case03x12K17.closed
#print axioms Green28R16.Case04x04K17.closed
#print axioms Green28R16.Case04x05K17.closed
#print axioms Green28R16.Case04x06K17.closed
#print axioms Green28R16.Case04x07K17.closed
#print axioms Green28R16.Case04x08K17.closed
#print axioms Green28R16.Case04x09K17.closed
#print axioms Green28R16.Case04x10K17.closed
#print axioms Green28R16.Case04x11K17.closed
#print axioms Green28R16.Case05x05K17.closed
#print axioms Green28R16.Case05x06K17.closed
#print axioms Green28R16.Case05x07K17.closed
#print axioms Green28R16.Case05x08K17.closed
#print axioms Green28R16.Case05x09K17.closed
#print axioms Green28R16.Case06x06K17.closed
#print axioms Green28R16.Case06x07K17.closed
#print axioms Green28.Poly
#print axioms Green28.Binary
#print axioms Green28.Nonneg
#print axioms Green28.Fair
#print axioms Green28.binary_cofactor
#print axioms Green28R06.Normalized
#print axioms Green28R16.reduce_normalized
#print axioms Green28R16.gridOf
#print axioms Green28R16.Grid.three_extra
#print axioms Green28R16.three_by_three
#print axioms Green28R16.two_actual_classes
#print axioms Green28R16.fair_of_support_card_le_sixteen
