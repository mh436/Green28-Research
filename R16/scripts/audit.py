"""Public statement inventory and transitive dependency queries for the R16 candidate."""
from pathlib import Path
from check import ROOT

MATH = [
    "two_class_contradiction","coeff_two_cells","two_actual_classes",
    "support_shift","card_support_shift","reduce_normalized",
    "position","rankOf","Grid","position_mem","position_strict","rankOf_lt","position_rank","rankOf_strict",
    "position_initial","position_terminal","gridOf","Grid.minRows","Grid.minCols",
    "Grid.chain","Grid.size_bound","fair_of_grids","Grid.unit_chain_bound","Grid.first_contact",
    "Grid.cross","Grid.last_contact","Grid.rank_above","Grid.rank_window","Grid.packing",
    "equal_of_rank","level_lo","level_hi","equal_level","equal_from_levels","level_step","level_nest",
    "Grid.two_extra","Grid.three_extra","sharp_corner_sets","below","below_at","excluded","only_from_excluded","missing_partner",
    "forward_classes","reversed_classes","swapped_impossible","four_by_four_control",
    "three_by_three","direct_sum_product","shifted_binary_example","fair_of_support_card_le_ten",
    "fair_of_support_card_le_sixteen",
]
HISTORICAL = ["Green28.Fair","Green28.Binary","Green28.binary_cofactor","Green28R03.unit_pair_unique",
              "Green28R03.coeff_single_pair","Green28R06.strip_trailing","Green28R06.shifted_binary"]
SECTORS = [(r,c) for r in range(3,8) for c in range(r,16-r)]
def case(r,c):return f"Case{r:02}x{c:02}K16"
def names():
    return ["Green28R16."+n for n in MATH]+["Green28R16."+case(r,c)+".closed" for r,c in SECTORS if (r,c)!=(3,3)]+HISTORICAL
def content():
    targets=names()
    return ("import SupportSixteen\nimport FirstTen\nimport CornerEquality\nimport SharpCorners\nimport PositiveControl\n\n"+
            "\n".join("#check "+n for n in targets)+"\n\n"+"\n".join("#print axioms "+n for n in targets)+"\n").encode()
if __name__=="__main__":
    (ROOT/"lean/AuditR16.lean").write_bytes(content())
