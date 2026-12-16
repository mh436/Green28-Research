"""Illustrations and variable counts only. No SAT/Lean generation here."""
from collections import Counter
from math import comb
from check import ROOT,require,save
import json,sys

def product(X,Y):
    Z=Counter(x+y for x in X for y in Y)
    return dict(left=len(X),right=len(Y),support=len(Z),max_mass=max(Z.values()),valuation=min(Z),degree=max(Z))

def counts(s):
    pairs=[(r,c) for r in range(4,s) for c in range(r,s)
           if 2*r+c<=s+2 and r+c>=11+int(s>=21)]
    marks=sum(r+c for r,c in pairs)
    crossing=sum(comb(r,2)*comb(c,2) for r,c in pairs)
    windows=sum((r*c-2)*(s-1-r-c) for r,c in pairs)
    return dict(pairs=len(pairs),marks=marks,equality=crossing,threshold=windows,
                total=marks+crossing+windows,removed=sum(2*(r*c-2)+2*(s+1-r-c) for r,c in pairs))

def summary():
    big=10**80+31
    rep={'shift19':product([13],[17+big*i*i for i in range(19)]),
         'below18':product([0,3],[7*i for i in range(9)]),
         'above20':product([0,3],[7*i for i in range(10)]),
         'not_binary':product([0,3],[3*i for i in range(18)])}
    require([row['support'] for row in rep.values()]==[19,18,20,19],'support controls')
    require([row['max_mass'] for row in rep.values()]==[1,1,1,2],'mass controls')
    sizes={str(s):counts(s) for s in range(19,24)}
    require(sizes['19']['total']==9052,'variable count')
    return dict(examples=rep,syntactic_counts=sizes)

if __name__=='__main__':
    dst=ROOT/'evidence/boundaries.json'
    if sys.argv[1:]==['--record'] and not dst.exists():save(dst,summary())
    else:require(json.loads(dst.read_bytes())==summary(),'boundary check')
    print(summary()['syntactic_counts'])
