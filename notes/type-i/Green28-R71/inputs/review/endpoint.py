"""Index identities and case boundaries in the R68 audit supplement.
No search over dice.  The proof for arbitrary parameters is in endpoint.md.
"""
from collections import Counter
from pathlib import Path
import json

def sweep(limit):
    count=Counter()
    for r in range(1,limit+1):
        for d in range(1,limit+1):
            S=2*(r+d)
            e=S-d
            assert 5*S+r+4<=min(11*S//2+2*r+2,5*(S+1)+2*r+1,11*S+1,6*S+3)
            assert 2*(5*S+r+4)+S+r==11*S+3*r+8>=11*S+11
            if d<=r+1:
                # This only handles the complement p>=3u.  The arithmetic exclusion
                # for p<3u is the compensation-chain lemma of R68 global section 2.
                assert 6*S+3>=5*S+d+2
                continue
            lam=d-r
            assert 5*S+d+2>=5*S+r+4
            for t in range(1,d+1):
                u=2*S+t
                for theta in range(d-t+1):
                    p=2*u+S+theta
                    assert p<3*u and theta<d
                    k=S+d+t+theta
                    n=p-d
                    m=p-e
                    assert n-2*u==e+theta<S
                    assert n-(u+2*S)<=S and m-(u+2*S)<=2*d<S
                    assert k==m-u-S==p-S-u-e and k<2*S
                    assert 2*e+k-S==n-u-S
                    assert p-r-(u+2*S)<u
                    assert p-r-u-S-k==r+d
                    assert u+theta-S==k-d and u+theta-2*S==t+theta
                    assert S+e+t+theta-2*r==k
                    if t+theta==d:
                        assert n-(u+2*S)==S and k-S==2*d
                        assert (k-S)-lam==r+d and t+theta==d
                        count['boundary']+=1
                    else:
                        assert k-S<2*d and S+e+t+theta<2*S
                        count['interior']+=1
                    if p==5*S+r+2:count['old_equality']+=1
                    if p==5*S+r+3:count['old_plus_1']+=1
                    if theta<r:
                        assert p-r-2*u<S
                        count['original_second_step']+=1
                        continue
                    count['extended_second_step']+=1
                    q=p+r
                    N=p-r
                    j=theta-r
                    z=N-u
                    nu=N-2*u
                    assert 0<=j<d and 0<=j+lam<2*d and nu==S+j<u
                    assert nu-S==j and nu-2*S<0
                    assert 0<z<p and z-nu==u and z<u+2*S and z<2*u
                    assert z-S-(S+d+t+theta)==r+d
                    marked=2*e+j+lam
                    assert marked==S+d+theta<2*S
                    empty=q+S+z
                    assert empty==2*p-u+S<2*p
                    lower=empty-u
                    assert lower-(p+e)==marked
                    assert lower-(u+2*S)<p
                    l=theta-t
                    assert lower-u==p+l and l<d<e and 0<=p+l
                    if l<0:
                        count['negative_read']+=1
                        continue
                    count['nonnegative_read']+=1
                    if not l:count['zero_read']+=1
                    assert u+l==2*S+theta<p
                    assert u+l-S==marked-d
                    assert u+l-2*S==j+r
                    assert p+theta<2*p and p+theta==q+j
    assert count['negative_read']+count['nonnegative_read']==count['extended_second_step']
    assert count['boundary']+count['interior']==count['original_second_step']+count['extended_second_step']
    return dict(max_r=limit,max_d=limit,counts=dict(sorted(count.items())),
                scope='Identities at the shifted row, not realizability of any dice.')
out=json.dumps(sweep(64),sort_keys=True,indent=2)+'\n'
Path(__file__).with_suffix('.json').write_bytes(out.encode('ascii'))
print(out,end='')
