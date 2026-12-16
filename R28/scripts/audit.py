"""Generate public types and selected transitive queries. Never starts Lean."""
from check import ROOT
HISTORY=["Green28R27.fair_of_eight_sectors"]
SECTORS=["05-%02d"%c for c in range(6,11)]+["06-%02d"%c for c in range(6,9)]
def names():
    return HISTORY+["Green28R16.Case"+c.replace("-","x")+"K18.closed" for c in SECTORS]+[
        "Green28R28."+n for n in ["sizes_of_product","card_product_of_bits","unique_of_bits",
        "tail_closed","fair_of_support_card_le_eighteen","binary_factors","unique_sums","exact_eighteen_sizes"]]
def content():
    defs=["Green28.Poly","Green28.Binary","Green28.Nonneg","Green28.Fair","Green28R27.TailSize",
          "Green28R27.TailClosed","Green28R28.Sizes18"]
    return ("import Eighteen28\n\n"+"".join("#print "+n+"\n" for n in defs)+
            "\n".join(f"#check {n}\n#print axioms {n}" for n in names())+"\n").encode()
if __name__=="__main__":
    (ROOT/"lean/AuditR28.lean").write_bytes(content())
    print(len(names()),"transitive queries")
