"""R65 audit note. Symbolic index checks and small exhaustive local projections.
The global hypotheses are from residual.md and weights.md, not inferred by this program.
"""
from fractions import Fraction
from itertools import product
from collections import Counter
from pathlib import Path
import json

class T(tuple):
    def __add__(self,a):return T(x+y for x,y in zip(self,a))
    def __sub__(self,a):return T(x-y for x,y in zip(self,a))
    def __rmul__(self,n):return T(n*x for x in self)
zero,p,r,d,x=[T(t) for t in [(0,0,0,0),(1,0,0,0),(0,1,0,0),(0,0,1,0),(0,0,0,1)]]
b=2*r
e=b+d
S=e+d
u=S+x
M=e+S
i=M+u
P=(zero,e,S)
R=(zero,S,2*S)
def seen(j,Q):return [j-t for t in Q]

assert u+e-(2*e+x)==d
assert seen(u+e,R)==[u+e,x+e,x-d]
assert (u+e)-b==u+d
assert seen(u+S,R)==[u+S,u,x]
assert seen(2*u+S,R)==[2*u+S,2*u,u+x]
assert seen(u+S,P)==[u+S,u+d,u]
assert seen(u+e,P)==[u+e,u,x+e]
assert 2*u+S-i==x+d
assert (3*u-i)==2*x+d
assert M-2*e==d and M-u==e-x and i-2*u==e-x
assert Counter(M-a-b0 for a,b0 in product(P,repeat=2))==Counter({M:1,S:2,e:2,d:1,zero:2,e-S:1})
n=2*p+i
assert seen(n,(zero,u,p+e,p+S))==[2*p+i,2*p+M,p+u+S,p+u+e]
# The remaining local choice Z_(S+u) cannot be 1. L_(S+u)=Z_(S+u).
grid=[(z,z2) for z,z2 in product([0,1],repeat=2) if not z*z2 and z2>=z]
assert grid==[(0,0),(0,1)]
# Each of the two real rows has 1-a from a unit predecessor.
# Solve for the missing real entry in the rational basis; no limited alphabet assumed.
candidates=[]
for t in [0,1]:
    a0=1-1-t
    a1=1
    if a0<0:continue  # a0+a<0 since 0<a<1
    candidates.append([a0,a1])
assert candidates==[[0,1]]
# Coordinate at M and upper bound at i. Additional U terms are all nonpositive.
y_M=2-2*0
upper_i=max(F-2*2+3*0 for F in range(4))
assert (y_M,upper_i)==(2,-1)
f=lambda z:z**3+z-1
l=Fraction(6823,10000)
h=Fraction(6824,10000)
assert f(l)<0<f(h)
half=Fraction(1,2)
assert 0<half-h*h<half-l*l==Fraction(3446671,10**8)<Fraction(345,10000)
report=dict(basis=['p','r','d','x'],positive_B_indices=[2*p+M,2*p+i],
    sum_index=n,local_Z_pairs=grid,coefficients_of_one_and_a=candidates,
    quadratic_at_first=y_M,quadratic_at_second_at_most=upper_i,
    root_interval=[str(l),str(h)],cubic_at_endpoints=[str(f(l)),str(f(h))],
    smaller_ratio_strictly_below=str(half-l*l),
    note='Conditional symbolic checks only. No candidate dice constructed.')
data=(json.dumps(report,indent=2)+'\n').encode('ascii')
Path(__file__).with_suffix('.json').write_bytes(data)
print(data.decode('ascii'),end='')
