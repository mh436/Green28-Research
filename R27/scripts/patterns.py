"""Actual cell incidences, with zero-based row and column indices.
The two templates are due to the R27 independent cone review.
The last three cells of each pattern need only coincide, not exhaust a class.
"""
from itertools import product

TABLES = {
 (4,9): ([(0,5,2,3),(3,5,2,7),(2,8,3,7)],(2,0,0,3,1,2)),
 (3,11): ([(1,0,0,1),(0,3,2,1),(2,6,0,9),(1,10,2,9),
           (0,8,1,6),(2,8,1,9),(0,2,1,1)], (2,2,1,3,0,5)),
}

def pattern(r,c,flip):
    pairs,three=TABLES[r,c]
    def orient(row):
        return tuple((r-1-i if k%2==0 else c-1-i) if flip else i for k,i in enumerate(row))
    return [orient(pair) for pair in pairs],orient(three)

def row_clause(r,c,flip,ids):
    pairs,three=pattern(r,c,flip)
    clause=[]
    def atom(i,j,k,l):
        assert (i-k)*(j-l)<0
        return ids[("e",i,j,k,l) if i<k else ("e",k,l,i,j)]
    for i,j,k,l in pairs:
        clause.append(-atom(i,j,k,l))
        for u,v in product(range(r),range(c)):
            if u!=k and (u-i)*(v-j)<0:
                clause.append(atom(i,j,u,v))
    i,j,k,l,m,n=three
    clause.extend([-atom(i,j,k,l),-atom(i,j,m,n)])
    assert not any(-x in clause for x in clause)
    return list(dict.fromkeys(clause))
