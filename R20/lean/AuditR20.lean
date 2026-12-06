import ActualMass20
import ActualSquare20
import Cube20
import FlipCoefficients20
import FlipContact20
import FlipEnergy20
import FlipImpossible20
import GoldCount20
import GoldEdges20
import GoldenMass20
import GoldFour20
import GoldPair20
import GoldPrefix20
import GoldSide20
import GoldSiteCount20
import GoldWings20
import Incidence20
import IntegralOrbit20
import MarkedGraph20
import OrbitFactors20
import OriginalWings20
import QuadraticExclusion20
import QuadraticFactors20
import RealEmbeddingFactors20
import RealExclusions20
import RealGoldSide20
import RealNormTest20
import RowDegrees20
import RowSets20
import SquareCover20
import SupportTransfer20
import ThirdExclusion20
import ThirdSquares20
import ThreeValues20
import TraceRigidity20

#check Green28R20.actual_multiplicities
#check Green28R20.two_from_count
#check Green28R20.at_least_three_copies
#check Green28R20.offsets
#check Green28R20.SquareFrame
#check Green28R20.word_square_frame
#check Green28R20.transfer_pred
#check Green28R20.original_square_frame
#check Green28R20.actual_square_duality
#check Green28R20.pred
#check Green28R20.succ
#check Green28R20.successorSteps
#check Green28R20.corner
#check Green28R20.top
#check Green28R20.faces
#check Green28R20.step_iff
#check Green28R20.steps_card
#check Green28R20.faces_card
#check Green28R20.erase_corner
#check Green28R20.cube_corner
#check Green28R20.cube_faces
#check Green28R20.cube_corner_count
#check Green28R20.cube_out_bound
#check Green28R20.full_pred
#check Green28R20.full_top_inj
#check Green28R20.face_depth
#check Green28R20.real_discriminant
#check Green28R20.quadraticOrder
#check Green28R20.flipped_coordinates
#check Green28R20.binary_disjoint_pair
#check Green28R20.binary_of_binary_flip
#check Green28R20.fixed_energy
#check Green28R20.flip_energy
#check Green28R20.flip_mass
#check Green28R20.flip_energy_zero
#check Green28R20.no_binary_flip
#check Green28R20.GoldPair.edge_up
#check Green28R20.GoldPair.edge_down
#check Green28R20.GoldPair.wing_sources
#check Green28R20.GoldPair.other_predecessor
#check Green28R20.GoldPair.few_only
#check Green28R20.GoldPair.few_u
#check Green28R20.GoldPair.few_wings
#check Green28R20.RowEdge
#check Green28R20.GoldPair.coord2
#check Green28R20.GoldPair.u_solo
#check Green28R20.GoldPair.edge_no_loop
#check Green28R20.GoldPair.u_meet
#check Green28R20.GoldPair.u_fork
#check Green28R20.GoldPair.w_has_u
#check Green28R20.GoldPair.u_has_u
#check Green28R20.GoldPair.common_shift
#check Green28R20.GoldPair.pick_sources
#check Green28R20.GoldPair.forced_move
#check Green28R20.integer_golden_bounds
#check Green28R20.golden_counts
#check Green28R20.normalized_r_four
#check Green28R20.GoldPair
#check Green28R20.GoldPair.unit_at
#check Green28R20.GoldPair.p_pos
#check Green28R20.GoldPair.first_before
#check Green28R20.GoldPair.one_shadow
#check Green28R20.GoldPair.paired_zero
#check Green28R20.GoldPair.left_center_zero
#check Green28R20.GoldPair.wing_of_u
#check Green28R20.GoldPair.no_w_before
#check Green28R20.GoldPair.u_before_left
#check Green28R20.GoldPair.low_four
#check Green28R20.signedUSites
#check Green28R20.signedU_card
#check Green28R20.signedU_mem
#check Green28R20.u_beyond
#check Green28R20.GoldPair.wings_synchronized
#check Green28R20.edge_count
#check Green28R20.one_above
#check Green28R20.second_exclusion
#check Green28R20.first_two_exclusion
#check Green28R20.first_large_exclusion
#check Green28R20.IntegralOrbit
#check Green28R20.integral_orbit_odd
#check Green28R20.integral_orbit_bound
#check Green28R20.real_integral_orbit_test
#check Green28R20.incoming
#check Green28R20.outgoing
#check Green28R20.FirstGraph
#check Green28R20.actual_first_graph
#check Green28R20.SecondGraph
#check Green28R20.actual_second_graph
#check Green28R20.binary_factors_of_integral_orbits
#check Green28R20.WingLaw
#check Green28R20.normalized_pair_wings
#check Green28R20.original_pair_wings
#check Green28R20.normalized_not_quadratic
#check Green28R20.single_fraction_not_quadratic
#check Green28R20.four_fractional_values
#check Green28R20.four_fractional_values_right
#check Green28R20.binary_flip_of_quadratic_order
#check Green28R20.binary_factors_of_quadratic_order
#check Green28R20.binary_factors_of_real_norm
#check Green28R20.no_first
#check Green28R20.no_second_large
#check Green28R20.AtTwoSites
#check Green28R20.atTwo_reverse
#check Green28R20.exists_gold_pair
#check Green28R20.normalized_pair_low
#check Green28R20.normalized_pair_sides
#check Green28R20.original_pair_sides
#check Green28R20.sum_defect_of_product
#check Green28R20.real_embedding_norm_test
#check Green28R20.first_w_rule
#check Green28R20.first_v_rule
#check Green28R20.first_else_rule
#check Green28R20.second_w_degree
#check Green28R20.second_u_needs_w
#check Green28R20.second_else_rule
#check Green28R20.mark
#check Green28R20.mem_mark
#check Green28R20.steps
#check Green28R20.pred_mark
#check Green28R20.pred_pair
#check Green28R20.live_of_count
#check Green28R20.inactive_first
#check Green28R20.unit_capacity_cover
#check Green28R20.golden_square_cover
#check Green28R20.golden_square_dual
#check Green28R20.num_coeff_shift
#check Green28R20.normalized_strong
#check Green28R20.three_value_support_and_two_sites
#check Green28R20.four_values_through_57
#check Green28R20.third_row
#check Green28R20.no_third
#check Green28R20.doubleSites
#check Green28R20.w_only_bounds
#check Green28R20.w_square_geometry
#check Green28R20.actual_w_square_geometry
#check Green28R20.normalized_golden
#check Green28R20.normalized_consequences
#check Green28R20.unique_golden_spectrum
#check Green28R20.four_values_through_54
#check Green28R20.traceConstant
#check Green28R20.traceSlope
#check Green28R20.traceDefect
#check Green28R20.twice_trace
#check Green28R20.trace_scalar
#check Green28R20.quadratic_trace_rigid
#check Green28.Poly
#check Green28.Binary
#check Green28.Nonneg
#check Green28R17.Single
#check Green28R17.units
#check Green28R17.fracs
#check Green28R17.weightValues
#check Green28R17.split_lowest
#check Green28R18.three_value_quadratic
#check Green28R18.cofactor_integer_pairs
#check Green28R19.three_spectrum_and_sides
#check Green28R19.three_value_support

#print axioms Green28R20.actual_multiplicities
#print axioms Green28R20.two_from_count
#print axioms Green28R20.at_least_three_copies
#print axioms Green28R20.offsets
#print axioms Green28R20.SquareFrame
#print axioms Green28R20.word_square_frame
#print axioms Green28R20.transfer_pred
#print axioms Green28R20.original_square_frame
#print axioms Green28R20.actual_square_duality
#print axioms Green28R20.pred
#print axioms Green28R20.succ
#print axioms Green28R20.successorSteps
#print axioms Green28R20.corner
#print axioms Green28R20.top
#print axioms Green28R20.faces
#print axioms Green28R20.step_iff
#print axioms Green28R20.steps_card
#print axioms Green28R20.faces_card
#print axioms Green28R20.erase_corner
#print axioms Green28R20.cube_corner
#print axioms Green28R20.cube_faces
#print axioms Green28R20.cube_corner_count
#print axioms Green28R20.cube_out_bound
#print axioms Green28R20.full_pred
#print axioms Green28R20.full_top_inj
#print axioms Green28R20.face_depth
#print axioms Green28R20.real_discriminant
#print axioms Green28R20.quadraticOrder
#print axioms Green28R20.flipped_coordinates
#print axioms Green28R20.binary_disjoint_pair
#print axioms Green28R20.binary_of_binary_flip
#print axioms Green28R20.fixed_energy
#print axioms Green28R20.flip_energy
#print axioms Green28R20.flip_mass
#print axioms Green28R20.flip_energy_zero
#print axioms Green28R20.no_binary_flip
#print axioms Green28R20.GoldPair.edge_up
#print axioms Green28R20.GoldPair.edge_down
#print axioms Green28R20.GoldPair.wing_sources
#print axioms Green28R20.GoldPair.other_predecessor
#print axioms Green28R20.GoldPair.few_only
#print axioms Green28R20.GoldPair.few_u
#print axioms Green28R20.GoldPair.few_wings
#print axioms Green28R20.RowEdge
#print axioms Green28R20.GoldPair.coord2
#print axioms Green28R20.GoldPair.u_solo
#print axioms Green28R20.GoldPair.edge_no_loop
#print axioms Green28R20.GoldPair.u_meet
#print axioms Green28R20.GoldPair.u_fork
#print axioms Green28R20.GoldPair.w_has_u
#print axioms Green28R20.GoldPair.u_has_u
#print axioms Green28R20.GoldPair.common_shift
#print axioms Green28R20.GoldPair.pick_sources
#print axioms Green28R20.GoldPair.forced_move
#print axioms Green28R20.integer_golden_bounds
#print axioms Green28R20.golden_counts
#print axioms Green28R20.normalized_r_four
#print axioms Green28R20.GoldPair
#print axioms Green28R20.GoldPair.unit_at
#print axioms Green28R20.GoldPair.p_pos
#print axioms Green28R20.GoldPair.first_before
#print axioms Green28R20.GoldPair.one_shadow
#print axioms Green28R20.GoldPair.paired_zero
#print axioms Green28R20.GoldPair.left_center_zero
#print axioms Green28R20.GoldPair.wing_of_u
#print axioms Green28R20.GoldPair.no_w_before
#print axioms Green28R20.GoldPair.u_before_left
#print axioms Green28R20.GoldPair.low_four
#print axioms Green28R20.signedUSites
#print axioms Green28R20.signedU_card
#print axioms Green28R20.signedU_mem
#print axioms Green28R20.u_beyond
#print axioms Green28R20.GoldPair.wings_synchronized
#print axioms Green28R20.edge_count
#print axioms Green28R20.one_above
#print axioms Green28R20.second_exclusion
#print axioms Green28R20.first_two_exclusion
#print axioms Green28R20.first_large_exclusion
#print axioms Green28R20.IntegralOrbit
#print axioms Green28R20.integral_orbit_odd
#print axioms Green28R20.integral_orbit_bound
#print axioms Green28R20.real_integral_orbit_test
#print axioms Green28R20.incoming
#print axioms Green28R20.outgoing
#print axioms Green28R20.FirstGraph
#print axioms Green28R20.actual_first_graph
#print axioms Green28R20.SecondGraph
#print axioms Green28R20.actual_second_graph
#print axioms Green28R20.binary_factors_of_integral_orbits
#print axioms Green28R20.WingLaw
#print axioms Green28R20.normalized_pair_wings
#print axioms Green28R20.original_pair_wings
#print axioms Green28R20.normalized_not_quadratic
#print axioms Green28R20.single_fraction_not_quadratic
#print axioms Green28R20.four_fractional_values
#print axioms Green28R20.four_fractional_values_right
#print axioms Green28R20.binary_flip_of_quadratic_order
#print axioms Green28R20.binary_factors_of_quadratic_order
#print axioms Green28R20.binary_factors_of_real_norm
#print axioms Green28R20.no_first
#print axioms Green28R20.no_second_large
#print axioms Green28R20.AtTwoSites
#print axioms Green28R20.atTwo_reverse
#print axioms Green28R20.exists_gold_pair
#print axioms Green28R20.normalized_pair_low
#print axioms Green28R20.normalized_pair_sides
#print axioms Green28R20.original_pair_sides
#print axioms Green28R20.sum_defect_of_product
#print axioms Green28R20.real_embedding_norm_test
#print axioms Green28R20.first_w_rule
#print axioms Green28R20.first_v_rule
#print axioms Green28R20.first_else_rule
#print axioms Green28R20.second_w_degree
#print axioms Green28R20.second_u_needs_w
#print axioms Green28R20.second_else_rule
#print axioms Green28R20.mark
#print axioms Green28R20.mem_mark
#print axioms Green28R20.steps
#print axioms Green28R20.pred_mark
#print axioms Green28R20.pred_pair
#print axioms Green28R20.live_of_count
#print axioms Green28R20.inactive_first
#print axioms Green28R20.unit_capacity_cover
#print axioms Green28R20.golden_square_cover
#print axioms Green28R20.golden_square_dual
#print axioms Green28R20.num_coeff_shift
#print axioms Green28R20.normalized_strong
#print axioms Green28R20.three_value_support_and_two_sites
#print axioms Green28R20.four_values_through_57
#print axioms Green28R20.third_row
#print axioms Green28R20.no_third
#print axioms Green28R20.doubleSites
#print axioms Green28R20.w_only_bounds
#print axioms Green28R20.w_square_geometry
#print axioms Green28R20.actual_w_square_geometry
#print axioms Green28R20.normalized_golden
#print axioms Green28R20.normalized_consequences
#print axioms Green28R20.unique_golden_spectrum
#print axioms Green28R20.four_values_through_54
#print axioms Green28R20.traceConstant
#print axioms Green28R20.traceSlope
#print axioms Green28R20.traceDefect
#print axioms Green28R20.twice_trace
#print axioms Green28R20.trace_scalar
#print axioms Green28R20.quadratic_trace_rigid
#print axioms Green28.Poly
#print axioms Green28.Binary
#print axioms Green28.Nonneg
#print axioms Green28R17.Single
#print axioms Green28R17.units
#print axioms Green28R17.fracs
#print axioms Green28R17.weightValues
#print axioms Green28R17.split_lowest
#print axioms Green28R18.three_value_quadratic
#print axioms Green28R18.cofactor_integer_pairs
#print axioms Green28R19.three_spectrum_and_sides
#print axioms Green28R19.three_value_support
