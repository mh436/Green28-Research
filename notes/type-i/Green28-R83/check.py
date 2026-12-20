"""R83. Pure integer checks, including counter-controls; no search for dice."""
from itertools import product
from collections import Counter
from math import gcd
import json

def wide():
    n=Counter()
    for r,d in product(range(1,12),repeat=2):
        if r==d: continue
        b=2*r
        e=b+d
        S=e+d
        for x in (2*S,2*S+1,5*S+5):
            u=2*S+x
            for off in range(d,e):
                s=u+off
                t=s-2*S
                assert s-b-u<d and s-u<S
                assert s-e==t+S+d<u and t+3*d==s-e-b<u
                n['new_block_positions']+=1
            for j in range(d+1,S):
                bound=min(2*e,e+j)
                for k in range(S,bound):
                    m=x+k
                    assert k+2*S+d<u and k-e<S and k-e-d==k-S
                    assert k-b<S and k-b-d==k-e and k-e-j<0
                    assert k-b-j<d and k-S<min(b,j) and S+k-j<2*S
                    assert d+k-j<S and 2*d+k-j<S+d
                    assert S+d+k-j<2*S and m+2*d<u
                    assert u+k-e==m-e+2*S<u+e
                    assert u+S+k+2*d<u+3*S<2*u+e
                    n['new_index_cases']+=1
                    if k>S:n['past_S']+=1
            # Full division at both arguments, with several ordinary units.
            for j in sorted(set([d+1,e,S-1])):
                for k in range(S,min(2*e,e+j)):
                    E={u,u+j,u+S+2,u+S+e}
                    a=u+k
                    f=a+S
                    Z={i for i in range(f+1) if (i*43+x+j)%47<7}
                    Z.add(k)
                    Z.discard(k-S)
                    get=lambda arr,i: arr[i] if i>=0 else 0
                    L=[];J=[];G=[]
                    for i in range(f+1):
                        G.append(sum(i-t in Z for t in [0,S,2*S]))
                        J.append(int(i in Z)-get(J,i-S))
                        L.append(G[-1]-get(L,i-S)-sum(get(L,i-t) for t in E))
                    assert L[a]==int(a in Z)+J[x+k]-sum(a-t in Z for t in E)
                    assert L[a]+L[f]==G[f]-sum(f-t in Z for t in E)
                    n['over_S_divisions']+=1
    return n

def walks():
    n=Counter()
    for z,y in product(range(1,11),repeat=2):
        m=z+y
        g=gcd(z,y)
        R=m//g
        def walk(seq):
            # Prefixes with span <18. No repeated point, no gap m.
            n['injective_prefixes']+=1
            if len(seq)>R:
                ds=[b-a for a,b in zip(seq,seq[R:])]
                assert all(abs(a)>=2*m and a% m==0 for a in ds)
                assert all(a*ds[0]>0 for a in ds)
                assert len(seq)<=R*(1+17//(2*m))
                n['multiple_period_window']+=1
            for h in (z,-y):
                w=seq[-1]+h
                if w==0:
                    assert len(seq)==R
                    assert set(range(g,m,g))<={a-b for a in seq for b in seq}
                    moves=[b-a for a,b in zip(seq,seq[1:]+[0])]
                    assert moves.count(z)==y//g and moves.count(-y)==z//g
                    assert sum(i==j for i,j in zip(moves,moves[1:]+moves[:1]))>=abs(y-z)//g
                    n['cycles']+=1
                elif w not in seq and w-m not in seq and w+m not in seq:
                    if max(max(seq),w)-min(min(seq),w)<18:
                        walk(seq+[w])
        walk([0])
    return n

def pairing():
    n=Counter()
    # Two-step cycles, including several simultaneous cycles.
    for z in range(1,9):
        for S in range(z+2,22,2):
            for d in range(1,S//2):
                e=S-d
                if z>=e:continue
                j=S-z
                U=(0,j,S+z)
                for bits in range(1,1<<min(7,e-z)):
                    P={i for i in range(bits.bit_length()) if (bits>>i)&1}
                    C=P|{i+z for i in P}
                    if len(C)!=2*len(P): continue
                    T={i+a for a in U for i in C}
                    if len(T)!=3*len(C):continue
                    assert all(not (t-S in T and t+S in T) for t in T)
                    loose={t for t in T if t-S not in T and t+S not in T}
                    step=S-3*z
                    loss=P-{i+step for i in P}
                    assert len(loose)==2*len(loss)
                    assert {S+2*z+i for i in loss}=={a for a in loose if a in {S+z+k for k in C}}
                    assert bool(loose)==(step!=0)
                    if step:
                        cap=(e-z+abs(step)-1)//abs(step)
                        assert len(loss)*cap>=len(P)
                    for i in loss:
                        target=S+2*z+i
                        assert target+S+d not in T
                        marks=C|{k-d for k in C}|{k+2*S for k in C}
                        assert S+target-j not in marks
                    if len(P)>1:n['multi_cycle']+=1
                    n['three_rows']+=1
                    if len(loss)<len(P) and step:n['partial_cross_match']+=1
    return n

def thirds():
    n=Counter()
    # Local proof by residues mod z. Index 0 denotes t=x-6z.
    for tdiv in range(5):
        for ones in product((0,1),repeat=9+tdiv):
            Z={i-tdiv for i,v in enumerate(ones) if v}
            if any(j-i in (2,3,4) for i in Z for j in Z):continue
            J=lambda i:sum((-1)**j for j in range(6) if i-3*j in Z)
            if not all(J(i)==1 for i in (6,7,8)):continue
            if 6 in Z:
                assert tdiv>=4 and -4 in Z and -3 not in Z
                n['no_positive_step_at_alpha']+=1
            else:
                assert 0 in Z
                if -1 in Z or 1 in Z:
                    # The J triple by itself allows a neighbor; it is the real
                    # Q+v+2S+k overload in thirds.md that excludes this case.
                    k=0 if 1 in Z else -1
                    assert J(k+3+1)==-1 and J(k+6)==1 and J(k+8)==1
                    n['row_overload']+=1
                else:
                    n['no_neighbor_at_t']+=1
    # Exclude two zero endpoints and zero middle by h+a+h or a+a overload.
    modes=[]
    for l,m,r in product(range(2),repeat=3):
        if l and r: continue
        if not m or (not l and not r):continue
        modes.append([l,m,r])
    assert modes==[[0,1,1],[1,1,0]]
    for z in range(2,38,2):
        S=3*z
        for d in range(1,S//2):
            e=S-d
            K=min(2*e,e+2*z)
            assert S<K<5*z
            for t in range(K):
                x=t+2*S
                u=x+2*S
                if t>=4*z:
                    assert 0<=t-4*z<z
                    assert (t-4*z)+10*z==x
                for k in (t,t-z):
                    if k<0:continue
                    assert k+z<S+e<2*S and 2*S+k+d<u
                    assert 2*S+k+2*z in (x+z,x+2*z)
                    assert 2*S+k+2*z-4*z==k+z+S
                    assert x+4*z+d<u
                    n['thirds_integers']+=1
    assert n['no_positive_step_at_alpha'] and n['no_neighbor_at_t']
    return {'counts':n,'necessary_bits':modes}

def stop():
    # Z words ending at x+2z. Width is measured in z units.
    n=Counter()
    def rec(chars,coord):
        if len(chars)>=9:
            if tuple(coord[-3:])==(1,1,1) and tuple(chars[-3:]) in ((1,1,0),(0,1,1)):
                x=len(chars)-3
                assert sum(chars[::-2]) - sum(chars[-2::-2])==1
                isolated=[i for i in range(x%2,x-3,2) if chars[i] and
                          not (i and chars[i-1]) and not chars[i+1]]
                assert isolated
                n['pattern_'+''.join(str(i) for i in chars[-3:])]+=1
                if x<15 and chars[x]:
                    assert x-10 in isolated
                    n['forced_minus_ten']+=1
        if len(chars)==31:return
        for value in (0,1):
            if value and any(len(chars)>=a and chars[-a] for a in (2,3,4)): continue
            j=value-(coord[-3] if len(chars)>=3 else 0)
            if abs(j)<=1:rec(chars+[value],coord+[j])
    rec([],[])
    assert n['forced_minus_ten']>0
    return n

def example():
    # This is intentionally NOT a pair of dice.
    r,d,b,e,S,u,z=6,9,12,21,30,120,10
    U=[0,S,u,u+2*z,u+4*z]
    Z={0,z,S+2*d,S+2*d+z}
    assert len({i+j for i in U for j in Z})==len(U)*len(Z)
    assert not ({i-j for i in Z for j in Z}&{d,e,S,r,r+d,S-r,S+r})
    L=[];J=[]
    for i in range(250):
        J.append(int(i in Z)-(J[i-S] if i>=S else 0))
        L.append(sum(i-j in Z for j in (0,S,2*S))-sum(L[i-j] for j in U[1:] if j<=i))
    K=min(2*e,e+2*z)
    assert {i for i in Z if i<K}=={0,z}
    values={}
    for k in (0,z):
        indices=[u+S+k-t for t in U[3:]]
        assert set(indices)&Z=={z-k}
        assert all(i+d not in Z and i-e not in Z for i in indices)
        assert J[u-2*S+k]==1 and L[u+k]==0 and L[u+S+k]==-1
        matrix=[]
        for s in U[2:]:
            row=[]
            for t in U[2:]:
                i=S+k+s-t
                val=(J[i] if i>=0 else 0)+int(i+d in Z)
                row.append(val)
            assert sorted(row)==[-1,0,1]
            matrix.append(row)
        assert all(sorted(col)==[-1,0,1] for col in zip(*matrix))
        values[k]=matrix
    assert J[80]==0
    return dict(U=U,Z=sorted(Z),triangles=values,broken_J80=J[80])

if __name__=='__main__':
    if not __debug__:raise SystemExit('enable assertions')
    print(json.dumps(dict(cross=wide(),walks=walks(),pair=pairing(),AP=thirds(),stop=stop(),relaxation=example()),sort_keys=True,indent=2))
