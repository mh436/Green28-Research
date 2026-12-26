"""Check the worked example plus diagnostic controls, without invoking Lean."""
from pathlib import Path
from fractions import Fraction as Q
import sys
if not __debug__:raise RuntimeError('assertions disabled')
sys.path.insert(0,str(Path(__file__).resolve().parent))
import crosscheck, four
U=(0,2,9,16,18)
V=(3,5,7,14)
W=(4,11,13,15)
assert (list(U),list(V),list(W)) in crosscheck.gen(18,4,5)
assert not crosscheck.prefix(U,V,W,only_F=True)[0]
assert not four.scan(U,V,36,1000,W)[0]
# Stopping early must not cause a rejection.
assert four.scan(U,V,5,1000,W)[0] and four.scan(U,V,36,1,W)[0]
assert crosscheck.prefix(U,V,W,budget=1)[0]
# Relax the two-level assumption. A single factor B=1 gives a possible
# continuation for the all-heavy support {0,18}.
assert crosscheck.prefix((0,18),(),())[0]
# Independently reconstruct the seven rows in the hand argument as
# polynomials in the variables b_i and a*b_i (before specialization).
def terms(n):
    return ([n-i for i in U if i<=n],[n-i for i in V if i<=n])
assert terms(1)==([1],[])
assert terms(2)==([2,0],[])
assert terms(3)==([3,1],[0])
assert terms(4)==([4,2],[1])
assert terms(5)==([5,3],[2,0])
assert terms(7)==([7,5],[4,2,0])
assert terms(9)==([9,7,0],[6,4,2])
assert Q(1,2)**3+Q(1,2)<1
print('Worked example, unresolved cutoffs and relaxed positive control verified.')
