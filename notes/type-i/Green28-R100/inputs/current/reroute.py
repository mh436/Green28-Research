"""Adapted from the R100 research checker for the extra audit band. Rebuild all retained tables."""
import ast
from collections import Counter
from itertools import product
from pathlib import Path
import runpy
import json

home=Path(__file__).resolve().parent

def ceil_weight(h):
    if h==0:return 0
    # Sign of n-ha is the sign of n^3+n h^2-h^3 for either sign of h.
    return min(n for n in range(-5,6) if n**3+n*h*h-h**3>=0)

def pos(v):
    return all(i>=0 for i in v) and any(i!=0 for i in v)
def lt(x,y):
    return pos(y-x)

def independent(name,which):
    src=home/(name+'.py')
    donor=runpy.run_path(str(src))
    assert name=="band" and which==1
    stmt=[n for n in ast.walk(ast.parse(src.read_text(encoding='utf8')))
          if isinstance(n,ast.Assign) and getattr(n.targets[0],'id',None)=='indexes']
    ids=ast.literal_eval(stmt[0].value)
    M,initial=donor['build'](which)
    b,d,e,S,q,g,v=donor['data'](which)
    unit=lambda i:donor['Vec'](int(i==j) for j in range(4))
    assert e==b+d and S==e+d and v==2*g+q and b==unit(0)+unit(2) and d==unit(0)+unit(1)
    assert q==unit(0)+unit(3) and g==q+2*S+d-unit(0) and g-q-2*S==unit(1)
    zero=0*g
    assert initial==[(('Z',zero),1),(('Z',g-S),1)]
    allowed={'Z':{0,1},'T':{0,1},'G':{0,1,2},'L':{-1,0,1,2},'H':set(range(-3,5))}
    assert set(initial)=={(('Z',zero),1),(('Z',g-which*S),1)}
    table=[]; counts=Counter(); dom={}
    for id in ids:
        columns,orig,tag=M.tables[id]
        counts.update(columns)
        for c in columns:
            sym,j=c
            assert lt(j,4*g)
            dom[c]=({0} if lt(j,zero) else
                    allowed[sym]-({-1} if sym=='L' and lt(j,3*g) else set()))
            assert dom[c]==M.dom[c]
        sy=''.join(a for a,b in columns)
        i=columns[0][1]
        dif=[i-t for _,t in columns[1:]]
        light=[zero,e,S]
        if tag in ('G','T','UH','UL'):
            assert sy==dict(G='GZZZ',T='TZZZ',UH='THHH',UL='GLLL')[tag]
            assert dif==dict(G=[zero,S,2*S],T=light,UH=[zero,g,v],UL=[zero,g,v])[tag]
            def law(a,*r):
                return sum(r)==a and (tag!='UH' or sum(map(ceil_weight,r))<=1)
        elif tag in ('baseH','baseL'):
            assert lt(i,g) and dif==[zero] and sy==('HT' if tag=='baseH' else 'LG')
            law=lambda a,b:a==b
        elif tag=='columns':
            assert sy=='LG' and lt(i,2*g) and lt(i+v,4*g)
            assert -1*dif[0] in (zero,g,v)
            law=lambda a,b:a<1 or a==b==1
        elif tag=='gap':
            assert sy=='ZZ' and dif[0] in (g,v,v-g,e,S,d)
            law=lambda a,b:not(a and b)
        elif tag=='active':
            assert dif[0]==b and sy in ('LLH','LLT')
            if sy=='LLH':assert dif[1] in light
            else:assert (lt(i,2*g) and dif[1] in light) or any(
                lt(i-j,g) and dif[1]-j in light for j in (g,v))
            law=lambda a,b,c: c==0 or a>=b
        elif tag in ('response','next'):
            assert sy=='TTT' and dif[0]==(-1)*g
            if tag=='response':
                assert lt(i+q,g) and dif[1]==q
                law=lambda a,b,c:a==0 or b or c
            else:
                assert lt(i,g) and dif[1]==(-2)*g
                law=lambda a,b,c:not a or b or not c
        elif tag=='R100':
            assert i==2*S+d and sy=='TTTZ' and dif==[-g,q,2*S-g]
            k=i+q-g
            assert lt(i,g) and lt(zero,k) and lt(k,d) and lt(k,b)
            assert lt(g+v+i,5*g-S-e)
            law=lambda a,b,c,z:not(a and z and not b and not c)
        elif tag in ('R95','R95plus'):
            assert sy=='ZZ' and lt(i+2*q,g) and lt(i+q,2*S+e)
            if tag=='R95plus':
                assert lt(i+S,g) and dif[0]+v+S==zero
            else:assert dif[0] in (S-g,2*S-v)
            law=lambda a,b:a<=b
        else:raise AssertionError(tag)
        new={a for a in product(*(dom[x] for x in columns)) if law(*a)}
        assert set(orig)==new
        table.append((columns,new))
    for key,val in initial:
        assert val in dom[key]
        dom[key]={val}
    nodes=0
    def close(D):
        nonlocal nodes
        nodes+=1
        if nodes>20000:raise AssertionError('unexpected tree size')
        changed=True
        while changed:
            changed=False
            for cols,truth in reversed(table):
                options=[t for t in truth if all(j in D[k] for j,k in zip(t,cols))]
                if not options:return
                for i,k in enumerate(cols):
                    values=D[k].intersection(t[i] for t in options)
                    if len(values)<len(D[k]):
                        D[k]=values
                        changed=True
        choices=[k for k in D if len(D[k])>=2]
        assert choices,'unclosed assignment'
        key=min(choices,key=lambda x:(len(D[x]),-counts[x],x))
        for value in sorted(D[key]):
            close({**D,key:{value}})
    close(dom)
    return dict(tables=len(ids),variables=len(dom),new_search_nodes=nodes)

if __name__=='__main__':
    assert __debug__
    print(json.dumps(independent('band',1),indent=2,sort_keys=True))
