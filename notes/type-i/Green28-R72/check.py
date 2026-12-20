"""R72. Finite consistency checks over integers, not an existence test."""
from itertools import product
import json

# Independent local solve, using column weights in the order in R69.
slots=((1,0,0),(1,1,0),(1,0,1),(0,1,0),(0,1,1),(0,0,1))
def decode(mask):
    return tuple(sum(v[k] for j,v in enumerate(slots) if mask>>j&1) for k in range(3))
word={m:decode(m) for m in range(64) if max(decode(m))<=1}
G=lambda m:(m&37).bit_count()
def tuples(mode):
    # z,w,J,u+w,K,n in topological order. Missing v, negative w, or w>=0.
    options=[[0,1],[0,1] if mode==2 else [0],word,word if mode else [0],word,word]
    prev=((),(),(0,),(1,),(2,1),(4,3))
    def extend(seq,L,H,Y):
        i=len(seq)
        if i==6:
            yield tuple(seq)
            return
        for m in options[i]:
            if any(m&seq[j] for j in prev[i]):continue
            if i in [2,4] and m&seq[i-1]:continue # difference v-u
            l=G(m)-sum(L[j] for j in prev[i])
            h=tuple(word[m][k]-sum(H[j][k] for j in prev[i]) for k in range(3))
            y=sum(h)-sum(Y[j] for j in prev[i])
            if l<0 or (i in (3,4,5) and y!=0):continue
            if i==5 and (any(h) or l):continue
            yield from extend(seq+[m],L+[l],H+[h],Y+[y])
    return sorted(extend([],[],[],[]))
def verify():
    terms=[tuples(i) for i in range(3)]
    merged=sorted(set(t for group in terms for t in group))
    hit=[t for t in merged if t[4]&8]
    assert len(merged)==4 and hit==[(1,0,34,0,12,1)]
    assert not [t for t in hit if not(t[5]&1)]
    cases=0
    for x,b in product(range(6,51),range(2,51,2)):
        k=min(x,b)
        for l in range(k):
            pair=(l,x) if x<=b else (l+x,x+b)
            assert pair[1]-pair[0]==k-l>0
            cases+=1
    # Signs for mass comparisons and a rejected use of only two deficits.
    assert 68232**3+68232*10**10<10**15<68233**3+68233*10**10
    for count,need in ((2,1),(4,2),(6,3),(8,4),(5,3),(45,21)):
        assert count*(100000-68232)<need*68232
    # k=3 zero internal mass with all three deficits. Abstract zero matrix only.
    assert 0>=3-3 and 0<3-2
    return dict(baseline_words=merged,tag_counts=list(map(len,terms)),slot_2e=hit,
                after_forbidden_difference=[],edge_integer_controls=cases,
                a_interval_numerator=[68232,68233],denominator=100000,
                three_deficits_without_a_lower_bound=True)
print(json.dumps(verify(),indent=2,sort_keys=True))
