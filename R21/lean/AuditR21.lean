import ActualLow21
import ActualMasks21
import ActualTrace21
import CubicPrefix21
import FactorIntegers21
import FieldTrace21
import LeastUnit21
import MaskDivision21
import NoCubic21
import NormForm21
import NormRows21
import SecondBit21
import SecondRows21
import SingleResults21
import StandardReal21
import TraceRows21
import WeightDegree21
import ZeroTrace21

#check Green28R21.as_real_coeff
#check Green28R21.actual_low
#check Green28R21.unitMask
#check Green28R21.unitMask_coeff
#check Green28R21.unitMask_bits
#check Green28R21.mask_data
#check Green28R21.reverse_bitZ
#check Green28R21.opposite_zero
#check Green28R21.normalized_masks
#check Green28R21.short_actual_trace
#check Green28R21.orient_single
#check Green28R21.occupied_unit_zero
#check Green28R21.short_actual_second
#check Green28R21.plasticMask
#check Green28R21.plastic_row
#check Green28R21.plastic_early_impossible
#check Green28R21.binary_lift
#check Green28R21.factor_integral
#check Green28R21.single_fraction_field_invariants
#check Green28R21.long_first_unit
#check Green28R21.mixed_eval
#check Green28R21.integer_root_injective
#check Green28R21.mask_divides
#check Green28R21.cubic_coefficients
#check Green28R21.norm_of_plastic
#check Green28R21.short_no_cubic
#check Green28R21.normalized_degree_ge_four
#check Green28R21.mix
#check Green28R21.maskNorm
#check Green28R21.mix_deg
#check Green28R21.mix_at_zero
#check Green28R21.mix_top
#check Green28R21.reflect_pow_width
#check Green28R21.mix_reflect
#check Green28R21.norm_reverse
#check Green28R21.bitZ
#check Green28R21.bitZ_map
#check Green28R21.flip_integer
#check Green28R21.first_mul
#check Green28R21.power_gap
#check Green28R21.second_bit
#check Green28R21.expansion
#check Green28R21.second_row
#check Green28R21.prefix_cancel
#check Green28R21.cofactor_prefix
#check Green28R21.normalize_single
#check Green28R21.single_fraction_degree
#check Green28R21.single_fraction_trace_coefficients
#check Green28R21.five_fractional_values
#check Green28R21.five_fractional_values_right
#check Green28R21.integral_field_norm_bound
#check Green28R21.binary_factors_of_totally_real
#check Green28R21.shifted
#check Green28R21.shift_coeff
#check Green28R21.zero_pow_coeff
#check Green28R21.first_row
#check Green28R21.short_trace
#check Green28R21.rational_min_degree
#check Green28R21.single_degree_lt_values
#check Green28R21.single_degree_ge_three
#check Green28R21.zero_trace_early_impossible
#check Green28R21.short_zero_trace_bound
#check Green28R21.single_fraction_lt_half
#check Green28.Poly
#check Green28.Binary
#check Green28.Nonneg
#check Green28R17.Single
#check Green28R17.units
#check Green28R17.fracs
#check Green28R17.weightValues
#check Green28R17.split_lowest
#check Green28R17.Single.first_weight
#check Green28R17.Single.least_unit_contact
#check Green28R17.Single.reflected
#check Green28R17.Single.weight_ring
#check Green28R17.Single.dependent_weights
#check Green28R18.fractional_irrational
#check Green28R20.normalized_not_quadratic
#check Green28R20.binary_factors_of_real_norm
#check Green28R20.binary_of_binary_flip
#check Green28R20.flip_energy_zero

#print axioms Green28R21.as_real_coeff
#print axioms Green28R21.actual_low
#print axioms Green28R21.unitMask
#print axioms Green28R21.unitMask_coeff
#print axioms Green28R21.unitMask_bits
#print axioms Green28R21.mask_data
#print axioms Green28R21.reverse_bitZ
#print axioms Green28R21.opposite_zero
#print axioms Green28R21.normalized_masks
#print axioms Green28R21.short_actual_trace
#print axioms Green28R21.orient_single
#print axioms Green28R21.occupied_unit_zero
#print axioms Green28R21.short_actual_second
#print axioms Green28R21.plasticMask
#print axioms Green28R21.plastic_row
#print axioms Green28R21.plastic_early_impossible
#print axioms Green28R21.binary_lift
#print axioms Green28R21.factor_integral
#print axioms Green28R21.single_fraction_field_invariants
#print axioms Green28R21.long_first_unit
#print axioms Green28R21.mixed_eval
#print axioms Green28R21.integer_root_injective
#print axioms Green28R21.mask_divides
#print axioms Green28R21.cubic_coefficients
#print axioms Green28R21.norm_of_plastic
#print axioms Green28R21.short_no_cubic
#print axioms Green28R21.normalized_degree_ge_four
#print axioms Green28R21.mix
#print axioms Green28R21.maskNorm
#print axioms Green28R21.mix_deg
#print axioms Green28R21.mix_at_zero
#print axioms Green28R21.mix_top
#print axioms Green28R21.reflect_pow_width
#print axioms Green28R21.mix_reflect
#print axioms Green28R21.norm_reverse
#print axioms Green28R21.bitZ
#print axioms Green28R21.bitZ_map
#print axioms Green28R21.flip_integer
#print axioms Green28R21.first_mul
#print axioms Green28R21.power_gap
#print axioms Green28R21.second_bit
#print axioms Green28R21.expansion
#print axioms Green28R21.second_row
#print axioms Green28R21.prefix_cancel
#print axioms Green28R21.cofactor_prefix
#print axioms Green28R21.normalize_single
#print axioms Green28R21.single_fraction_degree
#print axioms Green28R21.single_fraction_trace_coefficients
#print axioms Green28R21.five_fractional_values
#print axioms Green28R21.five_fractional_values_right
#print axioms Green28R21.integral_field_norm_bound
#print axioms Green28R21.binary_factors_of_totally_real
#print axioms Green28R21.shifted
#print axioms Green28R21.shift_coeff
#print axioms Green28R21.zero_pow_coeff
#print axioms Green28R21.first_row
#print axioms Green28R21.short_trace
#print axioms Green28R21.rational_min_degree
#print axioms Green28R21.single_degree_lt_values
#print axioms Green28R21.single_degree_ge_three
#print axioms Green28R21.zero_trace_early_impossible
#print axioms Green28R21.short_zero_trace_bound
#print axioms Green28R21.single_fraction_lt_half
#print axioms Green28.Poly
#print axioms Green28.Binary
#print axioms Green28.Nonneg
#print axioms Green28R17.Single
#print axioms Green28R17.units
#print axioms Green28R17.fracs
#print axioms Green28R17.weightValues
#print axioms Green28R17.split_lowest
#print axioms Green28R17.Single.first_weight
#print axioms Green28R17.Single.least_unit_contact
#print axioms Green28R17.Single.reflected
#print axioms Green28R17.Single.weight_ring
#print axioms Green28R17.Single.dependent_weights
#print axioms Green28R18.fractional_irrational
#print axioms Green28R20.normalized_not_quadratic
#print axioms Green28R20.binary_factors_of_real_norm
#print axioms Green28R20.binary_of_binary_flip
#print axioms Green28R20.flip_energy_zero
