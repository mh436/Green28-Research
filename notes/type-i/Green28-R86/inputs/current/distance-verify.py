"""Small checker. Each node must be valid for EVERY completion of the marked positions."""
from collections import Counter
from pathlib import Path
import json
def verify(trees):
    expected=set()
    # All parameters with 4g-S-d < 6S+37, and also 11S+1 < 6S+37 if g=2S.
    for r in range(1,38):
        for d in range(1,38):
            S=2*(r+d)
            for gap in range(38):
                g=2*S+gap
                if d==r or 4*g-S-d>=6*S+37:continue
                if gap==0 and 11*S+1>=6*S+37:continue
                expected.add((r,d,gap))
    assert len(expected)==len(trees)
    stat=Counter()
    for r,d,gap,tree in trees:
        expected.remove((r,d,gap))
        S=2*(r+d)
        g=2*S+gap
        H=g+2*S
        e=S-d
        b=e-d
        assert H<=2*g and H+S+r<4*g-S-d
        def conflict(x,src):
            return any(abs(x-s) in (g,S,e,d,S-r,S//2,r) for s in src)
        def visit(src,node):
            mode,n,children=node
            assert 0<=n<H and all(0<=s<H for s in src)
            stat[mode]+=1
            if mode=='row':
                # F_n or F_{n-g} must be positive by a known mark.
                assert any(n-s-v in (0,e,S,2*e,S+e,2*S) for s in src for v in (0,g))
                # W_n >= 0. Build coefficient lists by expanding both sides.
                left=[n-t-u for t in (0,S,2*S) for u in (0,g+b)]
                right=[n-t-u for t in (0,S,2*S) for u in (b,g)]
                deficit=sum(i in src for i in right)-sum(i in src for i in left)
            else:
                assert n in src and 0<=n<2*d and 6*g+1-S-n>=6*S+37
                if mode=='low':
                    assert n+b in src and not children
                    stat['leaves']+=1
                    return
                if mode=='comp':
                    assert n<d and 4*g+S-d-n>=6*S+37
                    left=[n+d-r]
                else:
                    assert mode=='high'
                    left=[n+S+b]
                deficit=1-sum(i in src for i in left)
            assert deficit>0
            fresh=[i for i in left if i>=0 and i not in src and not conflict(i,src)]
            if not children:
                assert len(fresh)<deficit
                stat['leaves']+=1
                return
            assert sorted(set(fresh))==[i for i,_ in children]
            for i,sub in children:visit(src|{i},sub)
        visit({0},tree)
    assert not expected
    return dict(parameters=len(trees),nodes=sum(v for k,v in stat.items() if k!='leaves'),
                counts=stat,unresolved=0,offset=37)
if __name__=='__main__':
    if not __debug__:raise SystemExit('enable assertions')
    trees=json.loads(Path(__file__).with_name('distance-trees.json').read_bytes())
    receipt=verify(trees)
    # A sample with an invalid inference and an omitted parameter must both be rejected.
    for bad in [trees[1:],[trees[0][:3]+[['row',0,[]]]]+trees[1:]]:
        try:verify(bad)
        except AssertionError:continue
        raise ValueError('negative control accepted')
    receipt['negative_controls_rejected']=2
    msg=json.dumps(receipt,sort_keys=True,indent=2)
    Path(__file__).with_name('distance-check.json').write_bytes((msg+'\n').encode())
    print(msg)
