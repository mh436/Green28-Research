import ActualEnds26
import BandExclusion26
import BandValues26
import ContactBand26
import ContactReads26
import FirstDeviation26
import FirstLoss26
import FourthInverse26
import FourthNorm26
import LowerReads26
import MissingCube26
import NormSpectrum26
import OriginalBand26
import OriginalGrid26
import PrefixExclusion26
import PrefixReads26
import Reads26
import ReflectedRows26
import SaturatedRead26
import StrictQuartic26
import TenSpectrum26
import UpperReads26

#check Green28R26.Reads.initial_values
#check Green28R26.Reads.nonzero_reads
#check Green28R26.Reads.real_ends
#check Green28R26.Reads.excluded_rows
#check Green28R26.Reads.excluded_gap
#check Green28R26.Reads.swapped_endpoint
#check Green28R26.Reads.inverse_pair
#check Green28R26.Reads.quotient_options
#check Green28R26.short_equal_shift
#check Green28R26.strict_shift_of_second
#check Green28R26.Reads.contact_pair
#check Green28R26.Reads.contact_inverse
#check Green28R26.prefix_by_missing
#check Green28R26.first_four_prefix
#check Green28R26.step_coeff
#check Green28R26.prefix_multiples
#check Green28R26.first_loss
#check Green28R26.first_loss_polynomial
#check Green28R26.four_band_inverse
#check Green28R26.mask_tail_gap
#check Green28R26.tail_coefficients
#check Green28R26.inverse_cube_collect
#check Green28R26.inverse_cube_fourth
#check Green28R26.long_mask
#check Green28R26.Reads.W
#check Green28R26.Reads.V
#check Green28R26.Reads.lowQ
#check Green28R26.Reads.q2_front
#check Green28R26.Reads.w_formula
#check Green28R26.Reads.tail_upper
#check Green28R26.Reads.adjacent
#check Green28R26.Reads.early_w
#check Green28R26.Reads.early_j
#check Green28R26.third_diff
#check Green28R26.missing_cube_identity
#check Green28R26.mass_at_most_one
#check Green28R26.first_loss_cube
#check Green28R26.norm_fourth_bound
#check Green28R26.grid_nine_zero
#check Green28R26.long_ten_of_third_hole
#check Green28R26.QuarticGeometry
#check Green28R26.short_geometry
#check Green28R26.single_fraction_quartic_geometry
#check Green28R26.short_mask_facts
#check Green28R26.QuarticMaskGeometry
#check Green28R26.mask_geometry
#check Green28R26.single_fraction_quartic_mask
#check Green28R26.Reads.prefix_v
#check Green28R26.Reads.no_step_prefix
#check Green28R26.lift_step_inverse
#check Green28R26.Reads.prefix_read
#check Green28R26.Reads.prefix_low
#check Green28R26.Reads.prefix_pair
#check Green28R26.Reads.prefix_w
#check Green28R26.Reads.prefix_j
#check Green28R26.Reads
#check Green28R26.reads_exist
#check Green28R26.Reads.U
#check Green28R26.Reads.Q
#check Green28R26.Reads.base
#check Green28R26.Reads.early
#check Green28R26.Reads.quotient
#check Green28R26.Reads.first
#check Green28R26.Reads.small3
#check Green28R26.Reads.small4
#check Green28R26.Reads.contact
#check Green28R26.Reads.reflected_hole
#check Green28R26.Reads.third_at_unit
#check Green28R26.Reads.actual_fill
#check Green28R26.Reads.reflected_rows
#check Green28R26.Reads.later_w
#check Green28R26.wide_unit
#check Green28R26.short_quartic_strict
#check Green28R26.StrictGeometry
#check Green28R26.normalized_strict
#check Green28R26.single_fraction_quartic_strict
#check Green28R26.occupied_tags
#check Green28R26.grid_cubic_upper
#check Green28R26.least_loss_ten
#check Green28R26.quartic_short_ten
#check Green28R26.normalized_ten
#check Green28R26.single_fraction_ten
#check Green28R26.single_fraction_ten_right
#check Green28R26.Reads.v_measure
#check Green28R26.Reads.v_bounds
#check Green28R26.Reads.toWindow
#check Green28R26.Reads.au
#check Green28R26.Reads.least
#check Green28R26.Reads.pal
#check Green28R26.Reads.deep
#check Green28.Poly
#check Green28.Nonneg
#check Green28.Binary
#check Green28R17.fracs
#check Green28R17.units
#check Green28R17.weightValues
#check Green28R17.Single
#check Green28R17.Single.least_unit_contact
#check Green28R18.reverse_values
#check Green28R21.unitMask
#check Green28R21.normalize_single
#check Green28R21.normalized_degree_ge_four
#check Green28R22.side_exists
#check Green28R22.quartic_cofactor
#check Green28R22.quartic_trace_and_second
#check Green28R22.short_quartic_shape
#check Green28R22.quartic_last_small
#check Green28R23.reciprocal_contact_hole
#check Green28R23.third_band_unique
#check Green28R23.single_fraction_quartic_gap
#check Green28R24.InverseAt
#check Green28R24.norm_flip_row
#check Green28R24.first_departure
#check Green28R24.Grid.witnesses
#check Green28R24.grid_count_exact
#check Green28R24.tag_bound
#check Green28R24.quartic_minus_one
#check Green28R24.short_quartic_three
#check Green28R25.short_quartic_hole
#check Green28R25.short_quartic_ten_of_hole
#check Green28R25.normalized_three_columns
#check Green28R25.single_fraction_three_columns

#print axioms Green28R26.Reads.initial_values
#print axioms Green28R26.Reads.nonzero_reads
#print axioms Green28R26.Reads.real_ends
#print axioms Green28R26.Reads.excluded_rows
#print axioms Green28R26.Reads.excluded_gap
#print axioms Green28R26.Reads.swapped_endpoint
#print axioms Green28R26.Reads.inverse_pair
#print axioms Green28R26.Reads.quotient_options
#print axioms Green28R26.short_equal_shift
#print axioms Green28R26.strict_shift_of_second
#print axioms Green28R26.Reads.contact_pair
#print axioms Green28R26.Reads.contact_inverse
#print axioms Green28R26.prefix_by_missing
#print axioms Green28R26.first_four_prefix
#print axioms Green28R26.step_coeff
#print axioms Green28R26.prefix_multiples
#print axioms Green28R26.first_loss
#print axioms Green28R26.first_loss_polynomial
#print axioms Green28R26.four_band_inverse
#print axioms Green28R26.mask_tail_gap
#print axioms Green28R26.tail_coefficients
#print axioms Green28R26.inverse_cube_collect
#print axioms Green28R26.inverse_cube_fourth
#print axioms Green28R26.long_mask
#print axioms Green28R26.Reads.W
#print axioms Green28R26.Reads.V
#print axioms Green28R26.Reads.lowQ
#print axioms Green28R26.Reads.q2_front
#print axioms Green28R26.Reads.w_formula
#print axioms Green28R26.Reads.tail_upper
#print axioms Green28R26.Reads.adjacent
#print axioms Green28R26.Reads.early_w
#print axioms Green28R26.Reads.early_j
#print axioms Green28R26.third_diff
#print axioms Green28R26.missing_cube_identity
#print axioms Green28R26.mass_at_most_one
#print axioms Green28R26.first_loss_cube
#print axioms Green28R26.norm_fourth_bound
#print axioms Green28R26.grid_nine_zero
#print axioms Green28R26.long_ten_of_third_hole
#print axioms Green28R26.QuarticGeometry
#print axioms Green28R26.short_geometry
#print axioms Green28R26.single_fraction_quartic_geometry
#print axioms Green28R26.short_mask_facts
#print axioms Green28R26.QuarticMaskGeometry
#print axioms Green28R26.mask_geometry
#print axioms Green28R26.single_fraction_quartic_mask
#print axioms Green28R26.Reads.prefix_v
#print axioms Green28R26.Reads.no_step_prefix
#print axioms Green28R26.lift_step_inverse
#print axioms Green28R26.Reads.prefix_read
#print axioms Green28R26.Reads.prefix_low
#print axioms Green28R26.Reads.prefix_pair
#print axioms Green28R26.Reads.prefix_w
#print axioms Green28R26.Reads.prefix_j
#print axioms Green28R26.Reads
#print axioms Green28R26.reads_exist
#print axioms Green28R26.Reads.U
#print axioms Green28R26.Reads.Q
#print axioms Green28R26.Reads.base
#print axioms Green28R26.Reads.early
#print axioms Green28R26.Reads.quotient
#print axioms Green28R26.Reads.first
#print axioms Green28R26.Reads.small3
#print axioms Green28R26.Reads.small4
#print axioms Green28R26.Reads.contact
#print axioms Green28R26.Reads.reflected_hole
#print axioms Green28R26.Reads.third_at_unit
#print axioms Green28R26.Reads.actual_fill
#print axioms Green28R26.Reads.reflected_rows
#print axioms Green28R26.Reads.later_w
#print axioms Green28R26.wide_unit
#print axioms Green28R26.short_quartic_strict
#print axioms Green28R26.StrictGeometry
#print axioms Green28R26.normalized_strict
#print axioms Green28R26.single_fraction_quartic_strict
#print axioms Green28R26.occupied_tags
#print axioms Green28R26.grid_cubic_upper
#print axioms Green28R26.least_loss_ten
#print axioms Green28R26.quartic_short_ten
#print axioms Green28R26.normalized_ten
#print axioms Green28R26.single_fraction_ten
#print axioms Green28R26.single_fraction_ten_right
#print axioms Green28R26.Reads.v_measure
#print axioms Green28R26.Reads.v_bounds
#print axioms Green28R26.Reads.toWindow
#print axioms Green28R26.Reads.au
#print axioms Green28R26.Reads.least
#print axioms Green28R26.Reads.pal
#print axioms Green28R26.Reads.deep
#print axioms Green28.Poly
#print axioms Green28.Nonneg
#print axioms Green28.Binary
#print axioms Green28R17.fracs
#print axioms Green28R17.units
#print axioms Green28R17.weightValues
#print axioms Green28R17.Single
#print axioms Green28R17.Single.least_unit_contact
#print axioms Green28R18.reverse_values
#print axioms Green28R21.unitMask
#print axioms Green28R21.normalize_single
#print axioms Green28R21.normalized_degree_ge_four
#print axioms Green28R22.side_exists
#print axioms Green28R22.quartic_cofactor
#print axioms Green28R22.quartic_trace_and_second
#print axioms Green28R22.short_quartic_shape
#print axioms Green28R22.quartic_last_small
#print axioms Green28R23.reciprocal_contact_hole
#print axioms Green28R23.third_band_unique
#print axioms Green28R23.single_fraction_quartic_gap
#print axioms Green28R24.InverseAt
#print axioms Green28R24.norm_flip_row
#print axioms Green28R24.first_departure
#print axioms Green28R24.Grid.witnesses
#print axioms Green28R24.grid_count_exact
#print axioms Green28R24.tag_bound
#print axioms Green28R24.quartic_minus_one
#print axioms Green28R24.short_quartic_three
#print axioms Green28R25.short_quartic_hole
#print axioms Green28R25.short_quartic_ten_of_hole
#print axioms Green28R25.normalized_three_columns
#print axioms Green28R25.single_fraction_three_columns
