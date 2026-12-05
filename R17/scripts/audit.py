"""Exact order of public Lean type checks and transitive axiom queries."""
from assemble import PAIRS, case
from check import ROOT

MAIN = """units fracs mem_units mem_fracs parts parts_disjoint eval_weights binary_mass
fiber mem_fiber Single fracs_reverse fracs_shift units_shift split_lowest Sub3 three_choices half_four unequal_four
PairChoice three_interiors single_fraction_six single_fraction_constraints weightValues weightValues_shift single_fraction_obstructions
InteriorSystem single_fraction_seven_of_four cofactor_in_subring four_quadratic_candidates
double_contact_cap double_contact_regular mask_coeff mask_product_count unique_zero_card overlap folded_overlap diameter_bound
normalized_diameter diameter_at_short trim_upper_strict two_missing_targets two_translates_lift
fair_from_folded_sizes axis_upper cross_sign_bound triangle_sign intMask asReal atWeight golden_expansion
prime_fair_product factors_of_seventeen seventeen_sizes fair_of_support_card_le_seventeen
seventeen_has_monomial_factor""".split()
SINGLE = """fraction positive below away decomposition read_class live contact_set equation groups_disjoint
ends two_units axis_budget support_upper two_unit_small reflected first_weight last_weight least_unit_contact
compensating unequal_weights inactive_ends off_diagonal at_least_five at_least_six distinct_count integer_weight_rows powers_in_weight_span
no_common_step two_independent two_values_not_half golden_if_two integer_masks golden_norm golden_support_multiple at_least_three_values interior_system
cofactor_coeff_in_ring weight_ring dependent_weights""".split()
HISTORY = """Green28.Poly Green28.Binary Green28.Nonneg Green28.Fair Green28.binary_cofactor
Green28R06.Normalized Green28R16.reduce_normalized Green28R16.gridOf Green28R16.Grid.three_extra
Green28R16.three_by_three Green28R16.two_actual_classes Green28R16.fair_of_support_card_le_sixteen""".split()


def names():
    return (["Green28R17."+n for n in MAIN]+["Green28R17.Single."+n for n in SINGLE]
            +["Green28R16."+case(r,c)+".closed" for r,c in PAIRS if (r,c)!=(3,3)]+HISTORY)


def content():
    return ("import PrimeSeventeen\nimport InteriorSystem\nimport GoldenNorm\nimport QuadraticBounds\nimport ContactSigns\nimport CosetCounts\n\n"
            +"\n".join("#check "+n for n in names())+"\n\n"
            +"\n".join("#print axioms "+n for n in names())+"\n").encode()


if __name__=="__main__":(ROOT/"lean/AuditR17.lean").write_bytes(content())
