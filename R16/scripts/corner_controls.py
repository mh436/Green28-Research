"""Check the path bound on actual small integer sumsets satisfying only the two corner uniqueness tests."""
from collections import Counter
from itertools import combinations
import json
def controls(maximum=11):
    by_size=[]
    for r in range(3,5):
        left=[(0,*a) for a in combinations(range(1,maximum+1),r-1)]
        for c in range(r,6):
            right=[(0,*b) for b in combinations(range(1,maximum+1),c-1)]
            accepted=0;smallest=None;example=None
            for X in left:
                for Y in right:
                    terms=Counter(i+j for i in X for j in Y)
                    if terms[X[-1]]!=1 or terms[Y[-1]]!=1:continue
                    accepted+=1
                    if len(terms)<r+c+2:raise ValueError((X,Y,terms))
                    if smallest is None or len(terms)<smallest:
                        smallest=len(terms);example=(X,Y)
            by_size.append(dict(r=r,c=c,examined=len(left)*len(right),unique=accepted,
                                smallest=smallest,example=example))
    return dict(maximum=maximum,by_size=by_size)
if __name__=="__main__":print(json.dumps(controls(),indent=2))
