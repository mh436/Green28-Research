"""Exact auxiliary checks. Python integers only, no interpreter call to Lean."""
import hashlib,json,sys,re
from screen import root,data,rows,test,run
from rows import verify

def sha(raw):
    return hashlib.sha256(raw).hexdigest()

def isolate(row):
    l,m,k,*_=row
    disc=k*k*m*m-4*m**3-4*k**3*l+18*k*m*l-27*l*l
    def num(j,d=1):
        return j**3+k*j*j*d+m*j*d**2+l*d**3
    assert disc<0 and num(0)<0<num(1) and -3<=l<0
    values=[num(x) for x in range(-3,4)]
    assert 0 not in values
    d=1<<20
    lo,hi=0,d
    while hi-lo>1:
        j=(hi+lo)//2
        if num(j,d)<0:lo=j
        else:hi=j
    assert num(lo,d)<0<num(hi,d)
    def box(x,y,z):
        a,b=sorted([y*lo*d,y*hi*d])
        u,v=sorted([z*lo*lo,z*hi*hi])
        return [x*d*d+a+u,x*d*d+b+v]
    extra=[box(1,-1,0),box(*row[3:6]),box(*row[6:9])]
    assert all(0<L<=U<d*d for L,U in extra)
    s=sorted(extra)
    assert all(x[1]<y[0] for x,y in zip(s,s[1:]))
    return dict(discriminant=disc,at_minus3_through3=values,root_numerators=[lo,hi],
                denominator=d,weight_numerators_over_d_squared=extra)

# The following are actual truncated input words. The symbols 0 and * mean
# (1,1) and (a,1-a), respectively. No base expansion in the verifier.
def example(i,w):
    t=rows[i-1]
    zero=(0,0,0)
    one=(1,0,0)
    a=(0,1,0)
    h=(1,-1,0)
    code={'0':(one,one),'.':(zero,zero),'*':(a,h),'u':(one,zero),
          'a':(a,zero),'h':(zero,h),'x':(zero,t[6:9]),'j':(zero,t[3:6])}
    A,B=zip(*(code[c] for c in w))
    prod=[[0,0,0] for _ in range(2*len(w)-1)]
    for u,(x,y,z) in enumerate(A):
        assert z==0
        for v,(r,s,t2) in enumerate(B):
            term=[x*r,x*s+y*r,x*t2+y*s]
            for j in range(3):prod[u+v][j]+=term[j]-y*t2*t[j]
    p,n=[j for j,c in enumerate(w) if c=='*']
    assert w[p+n]=='j' and p<n<3*p and n!=2*p and (i==5 or n<2*p)
    assert w[1:p].count('u')>=2
    first=next(j for j,x in enumerate(prod) if tuple(x) not in [zero,one])
    assert first>=len(w)
    return dict(word=w,p=p,n=n,units=[i for i in range(1,p) if w[i]=='u'],
                valid_prefix=[x[0] for x in prod[:first]],first_bad_index=first,
                first_bad_coordinate=prod[first],product_at_p_plus_n=prod[p+n])

def measure():
    assert __debug__
    verify()
    assert sha(data.read_bytes())=='136f0630ecb2402867399aa94a456f4330d83923a91931b91ee1b72d6134d676'
    paths=test()
    assert (json.dumps(paths,separators=(',',':'))+'\n').encode()==(root/'evidence/initial.json').read_bytes()
    assert paths['retained']==[4,5] and len(rows)==len(set(map(tuple,rows)))==36
    loosen=[]
    stages=[]
    for j in range(5):
        stages.append({op:[i for i,w in paths['paths'].items() if w[j][op]]
                       for op in ['multiples','departures']})
    assert stages[-1]['multiples']==[] and stages[0]['departures']==[4,5] and stages[1]['departures']==[5]
    for i,row in enumerate(rows,1):
        h=run(row,True)
        if h[-1]['multiples'] or any(q['departures'] for q in h):loosen.append(i)
    assert len(loosen)>2 and {4,5}<=set(loosen)
    return dict(script_sha256={f.name:sha(f.read_bytes()) for f in (root/'scripts').glob("*.py")
                               if f.stem in ['controls','screen','rows']},
                stages=stages,real_roots=[isolate(row) for row in rows],
                axis_only_retained=stages[-1]['multiples'],ignoring_unit_exclusion=loosen,
                local_examples={'4':example(4,'0u..u.*a..a*xhaahjhjhh'),
                                '5':example(5,'0u..u.*a..a.x....*jhaahj')})

def match_public(raw):
    assert len(raw)==2951 and sha(raw)=='9829135a9e789668c8050965c97a7ccbab8ef62a4efd64e77893a189dac9411f'
    assert hashlib.sha1(b'blob 2951\0'+raw).hexdigest()=='d8da6f5c9db4af7ae7f6ef1b9ac884c9573b72f0'
    chunk=raw.split(b'def remaining : List Palette := [')[1].split(b']')[0]
    assert [list(map(int,re.findall(rb'-?\d+',b))) for b in chunk.splitlines() if b.strip()]==rows
    return len(rows)

if __name__=='__main__':
    out=measure()
    if '--catalog' in sys.argv:
        from pathlib import Path
        print('matched',match_public(Path(sys.argv[sys.argv.index('--catalog')+1]).read_bytes()))
    f=root/'evidence/controls.json'
    if '--write' in sys.argv:f.write_bytes((json.dumps(out,indent=2,sort_keys=True)+'\n').encode())
    assert json.loads(f.read_bytes())==out
    print('Checked all integer screens, root intervals, and two truncated products.')
    print(out['local_examples'])
