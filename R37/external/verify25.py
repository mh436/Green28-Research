"""Recheck all rank tables, coefficient identities and independent order comparisons.
No solver or Lean. Run with the original archives, Python 3.10+ without -O."""
from pathlib import Path
import json,collections,hashlib,sys,math
from collect25 import parse,groups
from double25 import run,pairs
from weighted_rows import check
from residual_certificate import verify
from fractions import Fraction
from collections import Counter
assert __debug__
here=Path(__file__).resolve().parent
def j(f):return json.loads(f.read_bytes())
def sha(f):return hashlib.sha256(f.read_bytes()).hexdigest()
def dump(s,d):(here/s).write_text(json.dumps(d,ensure_ascii=False,sort_keys=True,indent=1)+'\n',encoding='utf8')
def spectral(table):
    x,y=table['X'],table['Y']
    tr={v:i for i,v in enumerate(table['sums'])}
    return [[tr[i+k] for k in y] for i in x]
def independent(t,w):
    # Every support sum is replaced with a rank. The actual values of
    # representative exponents play no part in the algebra checks below.
    grid=spectral(t)
    left,right=t['unitsX'],t['unitsY']
    r,c=len(left),len(right)
    s=len(t['sums'])
    if 'mirror' in w and w['mirror']:
        grid=[[s-1-z for z in row[::-1]] for row in grid[::-1]]
        left=left[::-1];right=right[::-1]
    rows=[[] for i in range(s)]
    for i in range(r):
        for k in range(c):rows[grid[i][k]].append((i,k))
    def term(i,k):
        return (() if left[i] else (i,))+(() if right[k] else (r+k,))
    if 'mirror' not in w:
        f=Counter()
        for q,i,k in w['rows']:
            for a,b in rows[i]:f[tuple(sorted(tuple(q)+term(a,b)))]+=1
            for a,b in rows[k]:f[tuple(sorted(tuple(q)+term(a,b)))]-=1
        plus=sorted((+f).elements());minus=sorted((-f).elements())
        match=w['m']
        assert len(match)==len(minus)==len(set(match))
        assert all(0<=a<len(plus) and Counter(plus[a])<=Counter(b) for a,b in zip(match,minus))
        assert len(plus)>len(minus) or any(plus[a]!=b for a,b in zip(match,minus))
        return
    value={j:Counter({():1}) for j in range(c) if right[j]}
    equations={}
    for level,block in enumerate(rows):
        misses=[(i,j) for i,j in block if j not in value]
        ex=Counter({():1})
        for i,k in block:
            if k not in value:continue
            for v,mult in value[k].items():
                aug=tuple(sorted(v+(() if left[i] else (i,))))
                ex[aug]-=mult
        if misses:
            assert len(misses)==1 and misses[0][0]==0
            value[misses[0][1]]=ex
        else:equations[level]=ex
    assert len(value)==c
    dest=Counter()
    for n,mon,u,d in w['rows']:
        assert d>0 and u!=0
        level=(list(reversed(t['sums'])).index(t['sums'][-1]-n) if w['mirror'] else t['sums'].index(n))
        for key,coef in equations[level].items():dest[tuple(sorted(key+tuple(mon)))]+=Fraction(u,d)*coef
    assert dest==Counter({():1})
def main():
    data={24:[],25:[]}
    totals=collections.defaultdict(Counter)
    summary=[]
    assert groups(25)==pairs()
    for r,c in groups(25):
        name=f'case{r:02d}-{c:02d}'
        src=here/'rank25'/f'{name}.txt'
        stamp=j(src.with_suffix('.json'))
        assert stamp['c']==sha(here/'ranks25.c') and stamp['raw']==sha(src)
        geom=parse(r,c,src.read_bytes())
        ray=run(r,c)
        assert ray['match']
        summary.append(dict(r=r,c=c,pivots=geom['summary'],rays=ray['tally'],a=stamp,b=ray['stamp'],matched=ray['match']))
        tables=geom['retained']
        if not tables:continue
        ws=j(here/'short25'/f'{name}.json')
        assert len(ws)==len(tables)
        for i,(t,w) in enumerate(zip(tables,ws)):
            s=len(t['sums'])
            assert (r,c) in groups(s)
            assert w
            single=min(t['unitsX'].count(0),t['unitsY'].count(0))==1
            if 'mirror' in w:
                verify(t,w)
                kind='identity'
                bad={**w,'rows':w['rows'][:-1]}
                test=verify
            else:
                check(t,w)
                kind='pair' if len(w['rows'])==1 else ('linear' if all(not row[0] for row in w['rows']) else 'multiplier')
                bad={**w,'m':w['m']+[-1]}
                test=check
            independent(t,w)
            try:test(t,bad)
            except AssertionError:pass
            else:raise AssertionError((r,c,i,'unexpected acceptance'))
            totals[s][kind]+=1
            totals[s]['geometric']+=1
            totals[s]['r29_single' if single else 'matched']+=1
            totals[s]['negative']+=1
            data[s].append(dict(table=t,formula=w,case=[r,c,i],kind=kind,already_r29=single))
    for s in data:
        assert [x['table'] for x in data[s]]==[t for a in j(here/f'full{s}.json')['coverage'] for t in a['tables']]
        totals[s]['groups']=len(groups(s))
        totals[s]['max_rep_degree']=max(x['table']['sums'][-1] for x in data[s])
        totals[s]['max_projection_dimension']=max(x['table']['dimension'] for x in data[s])
        dump(f'proof{s}.json',data[s])
    digest=dict(groups=len(summary),totals=dict(totals),pivots=sum(z['pivots'][3] for z in summary),rays=sum(z['rays'][3] for z in summary),max_ray=max(z['rays'][9] for z in summary),max_pivot=max(z['pivots'][-1] for z in summary),cases=summary)
    dump('small25.json',digest)
    print(json.dumps({k:v for k,v in digest.items() if k!='cases'}))
if __name__=='__main__':main()
