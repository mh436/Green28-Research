"""Affine index checks and small logical projections for R90-R92.
No claims on realization by dice. No solver and no external files.
"""
from itertools import product,permutations
from pathlib import Path
import json

class Vec(tuple):
    def __add__(self,other):return Vec(i+j for i,j in zip(self,other))
    def __sub__(self,other):return Vec(i-j for i,j in zip(self,other))
    def __rmul__(self,k):return Vec(k*i for i in self)
def basis(n):
    return [Vec(int(i==j) for i in range(n)) for j in range(n)]
def strict(terms):
    for key,x in terms.items():assert min(x)>=0 and max(x)>0,(key,x)
    return terms
def prefix():
    g,S,d,q,t=basis(5)
    b=S-2*d;e=S-d;v=2*g+q
    alpha=t+q
    C,V,A=g+alpha,v+t,g+t
    w=g+V-S
    i=C-3*S
    k=g+i-S
    assert C==V-g and C-v==t-g and V-2*g==alpha
    assert w-2*S==2*g+i and w-2*g==C-S
    assert w-v==A-S and w-S-g==V-2*S
    assert C-2*S==V-2*S-g and C-S==g+(alpha-S)
    assert i+S+g==V-2*S and k+v==4*g+alpha+q-4*S
    assert g+i-2*S==k-S and v+i-S==k+v-g
    assert k+g==2*g+i-S
    assert (i-3*S)+g+2*S==g+i-S
    assert 2*g+t-v==t-q and g+t+q-g==t+q
    assert v+t-2*S+g==v+(t+g-S)-S
    assert v+t-2*S==g+(t+q)-2*S+g
    assert (t+q-b)-(t+q-2*e)==S
    # Positive coordinates g-S, 2S-alpha, 2S-q, S. The formal slack
    # checks are sufficient, not necessary. Actual parameters may be dependent.
    x,y,z,s=basis(4)
    g=x+s;a=2*s-y;q=2*s-z;v=2*g+q;i=g+a-3*s
    return strict(dict(above_V=4*g-(2*g+a), above_C=3*g-(g+a),
       above_first=4*g-(3*g+a-s),above_second=4*g-(g+i-s+v),
       low_i=g-(i+s),early_cut=g-(i-3*s+2*q),above_vs=3*g-(2*g+a-s)))
def relay():
    # q=delta, b=3q+u, g=2S+3q+2d+w; four positive parameters.
    q,u,d,w=basis(4)
    b=3*q+u;e=b+d;S=b+2*d;g=2*S+3*q+2*d+w;v=2*g+q
    A=4*g-S-d
    for j in [q,2*q]:
        k=g+j+d;n=k+S
        assert n+g-2*S==2*g+j+d-S
        assert 2*g+j+d-2*S==v+j-q-2*S+d
        assert n-v+g==j+d+S-q
        assert g+j+q+S+2*d+g==v+j+S+2*d
        assert S+j+d-e==j+2*d
    m=g+q+d+S+v-g
    assert m==g+2*q+d+S+g and m-e==v+q+2*d
    return strict(dict(rise_1=g-2*d-5*q, rise_2=g-2*d-5*q-2*d,
       first_gap=g-2*d-(g+5*q-3*S),keep_low=g-(4*q+S),
       right_edge=g-(3*q+2*S+d),below_v=g-(3*q+S+2*d),
       extra_read=A-(v+2*S+4*q+d),last=A-(3*g+3*q+d+S),
       below_d=e-3*q,low_hole=S-(3*q+2*d)))
def phase_check():
    perms=list(permutations(range(3)))
    # Fill the three rows used in the two alternative readings,
    # given the columns explicitly forced by the text.
    p1=[s for s in perms if s[0]==1 and s[1]==0]
    p2=[s for s in perms if s[0]==1 and s[2]!=0]
    p3=[s for s in perms if s[0]==1 and s[1]==2]
    assert p1==p2==[(1,0,2)] and p3==[(1,2,0)]
    assert [s for s in perms if s[0]==0 and s[2]!=1]==[(0,1,2)]
    # Tentative missing alpha. Bit vector in order
    # Z_(alpha-S), G_C, G_(C-S), Z_i, L_V, L_(V-S), L_omega, L_(A-S).
    def survivors(drop):
        out=[]
        for a,c,h,i,lv,ls,lw,la in product(range(2),range(2),range(3),range(2),(-1,0),range(3),(-1,0),range(1,3)):
            if lv<0 and not a:continue
            # C uses at most its middle column, excluded if a=1.
            if a and c:continue
            if not a and lv==0 and c:continue
            if h!=c+i:continue
            if lw+la+ls!=1:continue
            if ls==0 and not h:continue
            if drop!='ladder' and lw<0 and not h:continue
            if drop!='contact' and i:continue
            out.append((a,c,h,i,lv,ls,lw,la))
        return out
    assert not survivors(None)
    controls={k:survivors(k)[0] for k in ['ladder','contact']}
    return dict(base=p1[0],far=p2[0],relay=p3[0],relaxed=controls)
def distances(r,d):
    S=2*(r+d)
    return [r,d,r+d,S-d,S-r,S,S+r]
def residues():
    out={}
    for q in range(1,7):
        free=[(r,d) for r,d in product(range(q),repeat=2) if all(h%q for h in distances(r,d))]
        if q<6:assert not free
        else:assert (1,1) in free
        out[q]=dict(total=q*q,left=free)
    # Special disjunction in prefix.md.
    assert [(r,d) for r,d in product(range(1,6),repeat=2) if r+2*d==5]==[(1,2),(3,1)]
    r,d=1,2;g=13;S=2*r+2*d;e=S-d;q=5;i=g+q-3*S
    assert g-i==13 and g-i-2*q==3 and 3*g+i+2*q-e==4*g-7<4*g-2*d
    return out
def grid(r,d,g,q):
    limits=distances(r,d)
    S=2*(r+d);x=g-S
    assert x>0 and 0<q<min(g,2*(S-d))
    ary=sorted(set(n*x+y for n in range(S//x+1) for y in range(0,2*S-n*x,q)))
    cuts=[g,g+q,2*g+q]+limits
    bad=[[i,j,j-i] for i in ary for j in ary if j-i in cuts]
    return dict(parameters=[r,d,g,q],low=ary,collisions=bad)
def expanded(r,d,g,q):
    S=2*(r+d);x=g-S
    assert x>0 and 0<q<min(g,2*(S-d))
    seeds=set()
    for n in range((2*S-1)//x+1):
        for m in range(1+(2*S-1)//q):
            pos=n*x+m*q
            if pos+q<2*S:seeds.add(pos)
    # Independent additive construction of the same set of departure points.
    chain={0}
    for t in range(2*S-q):
        if (t-x in chain) or (t-q in chain):chain.add(t)
    assert seeds==chain
    pts=sorted({t+h for t in seeds for h in (0,x,q,2*x+q,3*x+q)})
    assert set(range(0,2*S,q))<=set(pts) and max(pts)<3*g-S
    forbidden=set(distances(r,d)+[g,g+q,2*g+q])
    cuts=[[i,j,j-i] for i in pts for j in pts if j-i in forbidden]
    return dict(parameters=[r,d,g,q],departure=sorted(seeds),points=pts,
                collisions=cuts,hit_2d=(2*d in pts))
def extra():
    before=residues()[6]['left']
    after=[(r,d) for r,d in before if (2*d)%6]
    assert after==[(1,1),(3,1),(3,2),(3,4),(3,5),(5,5)]
    # 2d is a single position, not a translation-invariant forbidden distance.
    isolated=expanded(1,3,100,6)
    assert isolated['hit_2d'] and not isolated['collisions']
    free=expanded(1,7,100,6)
    assert not free['hit_2d'] and not free['collisions'] and len(free['points'])==21
    mixed=expanded(8,13,53,12)
    assert [11,24,13] in mixed['collisions']
    return dict(mod6=after,only_hole=isolated,expanded_free=free,mixed_example=mixed)
def combined():
    phase={}
    for x in range(1,6):
        remain=[(r,d) for r,d in product(range(x),repeat=2) if all(h%x for h in distances(r,d)[:6])]
        assert remain==([] if x<5 else [(k,k) for k in range(1,5)])
        if x==5:assert all((3*r+2*d)%5==0 for r,d in remain)
        phase[x]=remain
    six=extra()['mod6']
    # Residues determine divisibility. Strict margins use positivity,
    # different r,d and the representative lower bounds from the proof.
    left=[]; hit={}
    for r,d in six:
        if (r+3*d)%6==0:
            assert 3*r+d>6
            hit[str((r,d))]='minus'
        elif 3*(r+d)%6==0:
            assert r==d and 2*min(r,d)+6>6
            hit[str((r,d))]='plus'
        else:left.append((r,d))
    assert left==[(3,2),(3,4)]
    assert [r for r in range(1,10) if r%6==3]==[3,9]
    # Independent check of the labels directly in the two shifted sets.
    count=0
    for r,d in product(range(1,61),repeat=2):
        if r==d or (r%6,d%6) not in six:continue
        S=2*(r+d);q=6
        for x in [7,S,3*S+2]:
            g=S+x;v=2*g+q;e=S-d
            assert q<S and S+q<g and S+q+v<4*g
            h=g+q+S-e
            assert h==g+q+d and v+S-g==g+q+S
            lifts=[x+y for y in range(0,2*S,q)]
            assert all(y-x+v<4*g and y<3*g-S for y in lifts)
            assert h<3*g-S
            if (r%6,d%6) not in left:
                assert any(abs(y-h)==r for y in lifts)
            count+=1
    example=extra()['expanded_free']
    near=example['points']
    assert 96 in near and 113-96==17 and 114-113==1
    assert 114==84+30 and 30+6>=32 and 114 not in near
    assert 84-30>17 and 3*84-30>2*84+38 and 2*84-30>84+22
    assert all(t%6 for t in [1,7,8,9,15,16,17,22,38])
    return dict(x_remain=phase,collisions_by_sign=hit,left=left,spot_tests=count,
                extra_mark=113,another_lift=114,grid_pair=[96,113,17])
if __name__=='__main__':
    if not __debug__:raise SystemExit("Enable assertions")
    t=grid(8,13,53,12)
    assert [11,24,13] in t['collisions'] and all(h%11 and h%12 for h in distances(8,13))
    free=grid(1,7,100,6)
    assert free['collisions']==[]
    result=dict(prefix=prefix(),relay=relay(),phases=phase_check(),residues=residues(),mixed=t,projection_only=free,extended=extra(),combined=combined())
    msg=json.dumps(result,sort_keys=True,indent=2)
    Path(__file__).with_suffix('.json').write_bytes((msg+'\n').encode())
    print(msg)
