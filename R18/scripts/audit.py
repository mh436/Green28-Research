"""Public interfaces queried for their full types and transitive axioms."""
from check import ROOT

HISTORY = """Green28.Poly Green28.Binary Green28.Nonneg Green28R17.units Green28R17.fracs
Green28R17.weightValues Green28R17.Single Green28R17.split_lowest Green28R17.Single.equation
Green28R17.Single.first_weight Green28R17.Single.least_unit_contact Green28R17.Single.reflected
Green28R17.Single.cofactor_coeff_in_ring Green28R17.Single.no_common_step Green28R17.Single.at_least_three_values""".split()
PUBLIC = """four_values_of_small_unit_count five_units_of_three_values four_values_when_right_sparse
original_three_ends normalized_five_units original_values_repeat two_sites_force_midpoint three_values_repeat partner_span third_weight_partner
no_two_weight_residual three_value_quadratic cofactor_integer_pairs integral_quadratic_of_cubic
span_count three_value_span initial_band early_unit_column two_sided_band degree_span
no_endpoint_mass endpoint_partners first_inner_unit inner_units four_unit_layout
fractional_irrational affine_unique Alphabet alphabet_of_three true_row_counts
FirstUnit FourWord word_from_product zcoeff zcoeff_shift word_shape classify_rows exclude_contacts
Realizes short_counts_mem counts_correct no_scalar_row real_tile site_row project empty_box split_mask""".split()

def names():
    names18=PUBLIC+[f"Family{i}.classify" for i in range(5)]+[f"Core{i}.exclude" for i in range(9)]
    return ["Green28R18."+n for n in names18]+HISTORY

def content():
    return ("import FourValues\nimport Occurrences\n\n"+"\n".join("#check "+n for n in names())+"\n\n"+
            "\n".join("#print axioms "+n for n in names())+"\n").encode()

if __name__=="__main__":
    (ROOT/"lean/AuditR18.lean").write_bytes(content())
