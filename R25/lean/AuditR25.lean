import Directional25
import DoubleRead25
import FirstUnits25
import LayerCount25
import OriginalQuartic25
import OriginalSpectrum25
import Overlap25
import PairRows25
import QuarticEndpoint25
import QuarticHole25
import TernaryFourth25
import TernaryShift25
import TrinomialCoordinates25
import TrinomialLayers25
import TrinomialWords25

#check Green28R25.interval_count
#check Green28R25.overlap_bounds
#check Green28R25.reversed_weight
#check Green28R25.cross_contact
#check Green28R25.contact_bound
#check Green28R25.early_bound
#check Green28R25.Window
#check Green28R25.window_for
#check Green28R25.Window.G
#check Green28R25.Window.z
#check Green28R25.Window.data
#check Green28R25.Window.double_pair
#check Green28R25.mask_prefix_sides
#check Green28R25.unequal_double_contact
#check Green28R25.ExtraIn
#check Green28R25.Extra
#check Green28R25.count_in
#check Green28R25.extra_count
#check Green28R25.extra_at
#check Green28R25.big_lead
#check Green28R25.QuarticHoleData
#check Green28R25.quartic_data
#check Green28R25.single_fraction_quartic_hole
#check Green28R25.oriented_ternary
#check Green28R25.normalized_three_columns
#check Green28R25.single_fraction_three_columns
#check Green28R25.single_fraction_three_columns_right
#check Green28R25.first_extra
#check Green28R25.Window.flat_first
#check Green28R25.Window.touch_first
#check Green28R25.empty_extra
#check Green28R25.filled_extra
#check Green28R25.PairRep
#check Green28R25.PairRep.high
#check Green28R25.PairRep.drop
#check Green28R25.PairRep.compare
#check Green28R25.paired_row
#check Green28R25.first_integer_rows
#check Green28R25.lin_below_double
#check Green28R25.grid_hole_ten
#check Green28R25.short_quartic_ten_of_hole
#check Green28R25.short_quartic_endpoint
#check Green28R25.quartic_hole_row
#check Green28R25.short_quartic_hole
#check Green28R25.Trio.fourth_bonus
#check Green28R25.Trio.last_bound
#check Green28R25.Trio.spectrum
#check Green28R25.Trio.strict_towers
#check Green28R25.Trio.equal_slots
#check Green28R25.Trio.end_zeros
#check Green28R25.Trio.shifted_third
#check Green28R25.Trio.actual_polynomial
#check Green28R25.Trio.high_read
#check Green28R25.Trio.column_polynomial
#check Green28R25.Trio.column_index
#check Green28R25.Trio.Index
#check Green28R25.Trio.trimmed
#check Green28R25.Trio.column_rep
#check Green28R25.Trio.positive_row
#check Green28R25.Trio.noninteger_difference
#check Green28R25.Trio.unit_inputs
#check Green28R25.Trio.labelled_extra
#check Green28R25.Trio.empty_bound
#check Green28R25.sparse_inverse
#check Green28R25.Trio
#check Green28R25.Trio.b
#check Green28R25.Trio.f
#check Green28R25.Trio.cast_f
#check Green28R25.Trio.fbit
#check Green28R25.Trio.actual
#check Green28R25.Trio.full_at
#check Green28R25.Trio.f_end
#check Green28R25.Trio.offset_holes
#check Green28R25.Window.S
#check Green28R25.Window.ap
#check Green28R25.Window.I
#check Green28R25.Window.L
#check Green28R25.Window.K
#check Green28R25.Window.inv
#check Green28R25.Window.mask
#check Green28R25.Window.l0
#check Green28R25.Window.flip
#check Green28R25.Window.k0
#check Green28R25.Trio.S
#check Green28R25.Trio.mask
#check Green28R25.Trio.dim
#check Green28R25.Trio.rd
#check Green28R25.Trio.late
#check Green28R25.Trio.nonres
#check Green28R25.Trio.Index.cap
#check Green28R25.Trio.Index.entry
#check Green28R25.Trio.Index.higher
#check Green28.Poly
#check Green28.Nonneg
#check Green28.Binary
#check Green28R17.Single
#check Green28R17.fracs
#check Green28R17.units
#check Green28R17.weightValues
#check Green28R17.Single.least_unit_contact
#check Green28R18.reverse_values
#check Green28R21.unitMask
#check Green28R21.normalize_single
#check Green28R21.normalized_degree_ge_four
#check Green28R21.opposite_zero
#check Green28R22.Rep
#check Green28R22.side_exists
#check Green28R22.first_tower
#check Green28R22.second_tower
#check Green28R22.fractional_rep
#check Green28R22.degrees_and_leads
#check Green28R22.short_quartic_shape
#check Green28R23.corrected_row
#check Green28R23.short_quartic_gap
#check Green28R24.short_quartic_three
#check Green28R24.Grid.witnesses
#check Green28R24.series_actual
#check Green28R24.series_coeff
#check Green28R24.polynomial_unique
#check Green28R24.ternary_middle
#check Green28R24.ternary_resonance
#check Green28R24.three_column_spectrum
#check Green28R24.single_fraction_spectrum_bound
#check Green28R24.normalized_nine

#print axioms Green28R25.interval_count
#print axioms Green28R25.overlap_bounds
#print axioms Green28R25.reversed_weight
#print axioms Green28R25.cross_contact
#print axioms Green28R25.contact_bound
#print axioms Green28R25.early_bound
#print axioms Green28R25.Window
#print axioms Green28R25.window_for
#print axioms Green28R25.Window.G
#print axioms Green28R25.Window.z
#print axioms Green28R25.Window.data
#print axioms Green28R25.Window.double_pair
#print axioms Green28R25.mask_prefix_sides
#print axioms Green28R25.unequal_double_contact
#print axioms Green28R25.ExtraIn
#print axioms Green28R25.Extra
#print axioms Green28R25.count_in
#print axioms Green28R25.extra_count
#print axioms Green28R25.extra_at
#print axioms Green28R25.big_lead
#print axioms Green28R25.QuarticHoleData
#print axioms Green28R25.quartic_data
#print axioms Green28R25.single_fraction_quartic_hole
#print axioms Green28R25.oriented_ternary
#print axioms Green28R25.normalized_three_columns
#print axioms Green28R25.single_fraction_three_columns
#print axioms Green28R25.single_fraction_three_columns_right
#print axioms Green28R25.first_extra
#print axioms Green28R25.Window.flat_first
#print axioms Green28R25.Window.touch_first
#print axioms Green28R25.empty_extra
#print axioms Green28R25.filled_extra
#print axioms Green28R25.PairRep
#print axioms Green28R25.PairRep.high
#print axioms Green28R25.PairRep.drop
#print axioms Green28R25.PairRep.compare
#print axioms Green28R25.paired_row
#print axioms Green28R25.first_integer_rows
#print axioms Green28R25.lin_below_double
#print axioms Green28R25.grid_hole_ten
#print axioms Green28R25.short_quartic_ten_of_hole
#print axioms Green28R25.short_quartic_endpoint
#print axioms Green28R25.quartic_hole_row
#print axioms Green28R25.short_quartic_hole
#print axioms Green28R25.Trio.fourth_bonus
#print axioms Green28R25.Trio.last_bound
#print axioms Green28R25.Trio.spectrum
#print axioms Green28R25.Trio.strict_towers
#print axioms Green28R25.Trio.equal_slots
#print axioms Green28R25.Trio.end_zeros
#print axioms Green28R25.Trio.shifted_third
#print axioms Green28R25.Trio.actual_polynomial
#print axioms Green28R25.Trio.high_read
#print axioms Green28R25.Trio.column_polynomial
#print axioms Green28R25.Trio.column_index
#print axioms Green28R25.Trio.Index
#print axioms Green28R25.Trio.trimmed
#print axioms Green28R25.Trio.column_rep
#print axioms Green28R25.Trio.positive_row
#print axioms Green28R25.Trio.noninteger_difference
#print axioms Green28R25.Trio.unit_inputs
#print axioms Green28R25.Trio.labelled_extra
#print axioms Green28R25.Trio.empty_bound
#print axioms Green28R25.sparse_inverse
#print axioms Green28R25.Trio
#print axioms Green28R25.Trio.b
#print axioms Green28R25.Trio.f
#print axioms Green28R25.Trio.cast_f
#print axioms Green28R25.Trio.fbit
#print axioms Green28R25.Trio.actual
#print axioms Green28R25.Trio.full_at
#print axioms Green28R25.Trio.f_end
#print axioms Green28R25.Trio.offset_holes
#print axioms Green28R25.Window.S
#print axioms Green28R25.Window.ap
#print axioms Green28R25.Window.I
#print axioms Green28R25.Window.L
#print axioms Green28R25.Window.K
#print axioms Green28R25.Window.inv
#print axioms Green28R25.Window.mask
#print axioms Green28R25.Window.l0
#print axioms Green28R25.Window.flip
#print axioms Green28R25.Window.k0
#print axioms Green28R25.Trio.S
#print axioms Green28R25.Trio.mask
#print axioms Green28R25.Trio.dim
#print axioms Green28R25.Trio.rd
#print axioms Green28R25.Trio.late
#print axioms Green28R25.Trio.nonres
#print axioms Green28R25.Trio.Index.cap
#print axioms Green28R25.Trio.Index.entry
#print axioms Green28R25.Trio.Index.higher
#print axioms Green28.Poly
#print axioms Green28.Nonneg
#print axioms Green28.Binary
#print axioms Green28R17.Single
#print axioms Green28R17.fracs
#print axioms Green28R17.units
#print axioms Green28R17.weightValues
#print axioms Green28R17.Single.least_unit_contact
#print axioms Green28R18.reverse_values
#print axioms Green28R21.unitMask
#print axioms Green28R21.normalize_single
#print axioms Green28R21.normalized_degree_ge_four
#print axioms Green28R21.opposite_zero
#print axioms Green28R22.Rep
#print axioms Green28R22.side_exists
#print axioms Green28R22.first_tower
#print axioms Green28R22.second_tower
#print axioms Green28R22.fractional_rep
#print axioms Green28R22.degrees_and_leads
#print axioms Green28R22.short_quartic_shape
#print axioms Green28R23.corrected_row
#print axioms Green28R23.short_quartic_gap
#print axioms Green28R24.short_quartic_three
#print axioms Green28R24.Grid.witnesses
#print axioms Green28R24.series_actual
#print axioms Green28R24.series_coeff
#print axioms Green28R24.polynomial_unique
#print axioms Green28R24.ternary_middle
#print axioms Green28R24.ternary_resonance
#print axioms Green28R24.three_column_spectrum
#print axioms Green28R24.single_fraction_spectrum_bound
#print axioms Green28R24.normalized_nine
