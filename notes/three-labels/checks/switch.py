"""Check the local transition, its sharp prerequisites and the late-change sums."""
from itertools import product
from collections import Counter

if not __debug__:
    raise RuntimeError('Keep assertions enabled')


def allowed(word, forward=True, propagate=True):
    if sum(word[0]) != 1 or any(sum(t)>1 for t in word):
        return False
    for a,b in zip(word,word[1:]):
        if (forward and a[0]>b[0]) or (propagate and a[1]>sum(b)):
            return False
    return True


def check_words():
    # Read each word as (low, high) pairs. A high predecessor contributes
    # one unit to UL. The lower slot, once marked, persists.
    slots = list(product((0, 1), repeat=2))
    for n in range(1, 9):
        head_high = set()
        valid = set()
        for word in product(slots, repeat=n):
            if not allowed(word):
                continue
            s = ''.join('H' if high else 'L' if low else '-' for low,high in word)
            valid.add(s)
            if word[0][1]:
                head_high.add(s)
        assert valid == {'H'*k+'L'*(n-k) for k in range(n+1)}
        assert head_high == {s for s in valid if s[0]=='H'}
    print('Lengths 1..8, exactly n+1 words or n with a high head')
    # Drop the forward implication: LH. Drop UL: H then neither.
    reverse = [(1,0),(0,1)]
    gap = [(0,1),(0,0)]
    assert not allowed(reverse) and allowed(reverse,forward=False)
    assert not allowed(gap) and allowed(gap,propagate=False)


def check_offsets():
    counts=Counter()
    for r,d,x in product(range(1,15),range(1,37),range(1,32)):
        b=2*r
        e=b+d
        S=e+d
        u=S+x
        pmin=2*u+d+min(e,b+2*x,3*b)
        for j in range(d):
            J=2*e+j
            assert S+J < min(3*u,pmin)
            assert J-S==b+j<S and S+J-u==J-x
            counts['in range']+=1
            if j<2*x or pmin>=2*u+S:
                continue
            assert J-x-u==b+j-2*x<e
            assert S+J-b==2*S+j
            assert 2*S+j-u==S+j-x and S+j-x-u==j-2*x
            counts['late indices']+=1
            for v in range(2*u,2*S+j+1):
                assert 0<=2*S+j-v<S and 0<=v-2*S<S
                assert (v-2*S)+(2*S+j-v)==j
                counts['possible v indices']+=1
    print(dict(counts))


def check_late():
    # At S+J and 2S+j the unknowns are the two L values and the
    # aggregate contributions of units other than 0 and u.
    def possibilities(two_steps):
        last = 1-int(two_steps)
        return {(a,b,d) for a,b,c,d in product(range(3),repeat=4)
                if a+1+c==1 and a>=b and b+last+d>=1}
    late = possibilities(True)
    assert late and all(a==b==0 and d>=1 for a,b,d in late)
    # At a second-term change L_(S+j-x) can equal one.
    assert (0,0,0) in possibilities(False)
    print('A late change needs a further positive contribution')


if __name__=='__main__':
    check_words()
    check_offsets()
    check_late()
