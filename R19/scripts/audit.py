"""Exact order of the type queries and transitive axiom checks."""
from check import ROOT

PUBLIC = """three_spectrum_and_sides four_values_five_units three_value_support
four_values_through_45 four_values_right_through_45 two_third_positions
Family Family.Matches Family.width leftUnits rightUnits normalized_sides normalized_support
actual_word Word Word.row Word.first_w_row Residual.coords word_integer_rows strict_norms
first_mode second_mode classify_integer_rows actual_families Word.coordinates Word.lower_pure
Word.first_pure Word.second_pure Word.gold_pure Word.first_at_v Word.second_at_u Word.second_at_w
Word.second_at_zero Word.gold_at_v Word.first_side Word.gold_earliest Word.golden_side
Word.x_first Word.y_first Word.zero_v_slots Word.x_second Word.high_unique_v Word.y_cross
Word.second_side unit_sides_sum left_reflect shift_sides count_mass actual_mass norm_mass
support_estimates Word.single_partner Word.golden_shadow Word.no_golden_two Word.two_third_spectrum
Word.two_translates""".split()
HISTORY = """Green28.Poly Green28.Binary Green28.Nonneg Green28R17.fracs Green28R17.units
Green28R17.weightValues Green28R17.Single Green28R17.split_lowest Green28R17.single_fraction_obstructions
Green28R17.Single.reflected Green28R18.alphabet_of_three Green28R18.three_value_quadratic
Green28R18.cofactor_integer_pairs Green28R18.no_two_weight_residual Green28R18.three_values_repeat
Green28R18.initial_band Green28R16.card_support_shift""".split()

def names():
    return ["Green28R19."+n for n in PUBLIC]+HISTORY

def content():
    decls=names()
    return ("import ProductSupport19\nimport OriginalTwo19\n\n"+"\n".join("#check "+n for n in decls)+
            "\n\n"+"\n".join("#print axioms "+n for n in decls)+"\n").encode()

if __name__=="__main__":
    (ROOT/"lean/AuditR19.lean").write_bytes(content())
