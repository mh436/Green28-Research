"""Replay independent evidence for fixed output support sizes; Python 3.10+ only.
With --enumerate the rank tables are constructed from scratch as well.
No input file is executed. No Lean or network access. Use unmodified source.
"""
import sys,json,argparse,hashlib,time
from collections import Counter
from pathlib import Path
from cone_audit import scan,extend
from weighted_rows import check
from residual_certificate import verify,proof
assert __debug__
here=Path(__file__).resolve().parent
def read(p):return json.loads((here/p).read_bytes())
def sha(p):return hashlib.sha256((here/p).read_bytes()).hexdigest()
def finish22(s):
    tables=[t for c in read(f'full{s}.json')['coverage'] for t in c['tables']]
    simple=read(f'weighted{s}.json')
    assert len(tables)==len(simple)
    extra={}
    for i,(t,w) in enumerate(zip(tables,simple)):
        if w: continue
        alt=[c for direction in [True,False] if (c:=proof(t,direction,7))]
        assert alt,(i,t['X'],t['Y'])
        c=min(alt,key=lambda c:(len(c['rows']),c['degree']))
        verify(t,c)
        extra[str(i)]=c
    (here/f'extra{s}.json').write_text(json.dumps(extra,indent=2)+'\n',encoding='utf8')
def run(s,enumerate_all=False):
    data=read(f'full{s}.json')
    tables=[]
    assert data['s']==s
    pairs=[(r,c) for r in range(3,(s-1)//2+1) for c in range(r,s-r)]
    assert pairs==[(g['r'],g['c']) for g in data['coverage']]
    counts=Counter()
    for (r,c),case in zip(pairs,data['coverage']):
        if enumerate_all:
            current=scan(r,c,s)
            extend.cache_clear()
            assert json.loads(json.dumps(current))==case,(s,r,c)
        counts.update(case['counts'])
        for t in case['tables']:
            x,y,a,b,z=[t[key] for key in ('X','Y','unitsX','unitsY','sums')]
            assert x==sorted(set(x)) and y==sorted(set(y)) and x[0]==y[0]==0
            assert len(x)==len(a)==r and len(y)==len(b)==c and set(a)==set(b)=={0,1}
            assert a[0]==a[-1]==b[0]==b[-1]==1
            freq=Counter(u+v for u in x for v in y)
            assert len(freq)==s and z==sorted(freq)
            assert all((freq[u+v]==1)==bool(a[i]*b[j]) for i,u in enumerate(x) for j,v in enumerate(y))
            tables.append(t)
    assert len(tables)==counts['geometric'] and counts==data['counts']
    simple=read(f'weighted{s}.json')
    extra={} if s<22 else read(f'extra{s}.json')
    assert len(simple)==len(tables)
    assert set(extra)=={str(i) for i,w in enumerate(simple) if not w}
    cases=Counter()
    for i,(t,w) in enumerate(zip(tables,simple)):
        if w:
            cases['one_pair' if len(w['rows'])==1 else 'multi_unweighted' if not any(m for m,u,v in w['rows']) else 'weighted']+=1
            check(t,w)
            try:check(t,{**w,'m':w['m']+[-1]})
            except AssertionError:pass
            else:raise ValueError(('negative control',s,i))
        else:
            cases['polynomial']+=1
            c=extra[str(i)]
            verify(t,c)
            try:verify(t,{**c,'rows':c['rows'][:-1]})
            except AssertionError:pass
            else:raise ValueError(('polynomial negative control',s,i))
    names=[f'full{s}.json',f'weighted{s}.json']+([f'extra{s}.json'] if s>=22 else [])
    record=dict(s=s,pairs=len(pairs),numbers=counts,candidates=len(tables),certificates=cases,negative_controls=len(tables),
        max_representative_degree=max(t['sums'][-1] for t in tables),hashes={p:sha(p) for p in names})
    print(json.dumps(record,sort_keys=True),flush=True)
if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('sizes',type=int,nargs='+')
    p.add_argument('--enumerate',action='store_true')
    p.add_argument('--finish',action='store_true')
    a=p.parse_args()
    for s in a.sizes:
        if a.finish and s>=22:finish22(s)
        run(s,a.enumerate)
