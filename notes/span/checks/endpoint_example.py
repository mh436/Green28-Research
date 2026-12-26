"""Exact index checks for the worked example. No Lean."""
if not __debug__:raise RuntimeError('Enable assertions')
U={0,8,32,56,64}
V={12,20,43,49}
assert (len(U),len(V))==(5,4) and not U&V
W={64-i for i in V}
assert not (V&W or U&W)
def row(n):
    return tuple(sorted(n-x for x in U if x<=n)),tuple(sorted(n-x for x in V if x<=n))
assert row(0)==((0,),()) and row(4)==((4,),())
assert row(12)==((4,12),(0,))
assert row(32)==((0,24,32),(12,20))
# Normalize b0 to one using F0. The equality at 12 forces b4+b12=1-a<1.
# Since b4=F4 is binary, b4=0. At 32 the extra mass is at least a(1-a)>0.
D=max(U|V)-min(U|V)
S=max(V)-min(V)
p,q=sorted([min(V)-min(U|V),max(U|V)-max(V)])
assert (D,S,p,q)==(64,37,12,15)
assert 2*q<=3*p and p<q and D==p+q+S and 2*S>=D+7 and D+1==4*q+5
# The failure survives scaling, if the lattice version is used.
for h in [1,2,17,10**8]:
    assert h*D<4*h*q+5*h and h*D+7*h<=2*h*S
print("Example D=64, S=37, p=12, q=15. Checked exact supports at 0, 4, 12, 32 and lattice scaling.")
