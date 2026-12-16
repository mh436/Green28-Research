"""Check sizes, conic certificates, trimmed dependency closure, RUP, and the sixteen R31 tables.
This script uses only Python integers. It neither discovers supports nor runs Lean.
"""
from collections import Counter
from pathlib import Path
import argparse,gzip,json,sys
from check import ROOT,PARENT,require,digest,save
from cone import recipe
from roots import checker
from rup_check import verify

PAIRS=[(r,c) for r in range(4,20) for c in range(r,20) if 2*r+c<=21 and r+c>=11]
def geometry(raw):
    init=json.loads((ROOT/'evidence/initial.json').read_bytes())
    require(digest(raw)==init['files']['full19.json'],'R31 source')
    return [dict(r=v['r'],c=v['c'],table=t) for v in json.loads(raw)['coverage']
            if (v['r'],v['c']) in PAIRS for t in v['tables']]

def interpret(t,names,scale):
    X=[x*scale for x in t['X']];Y=[y*scale for y in t['Y']]
    require(X==sorted(set(X)) and Y==sorted(set(Y)) and X[0]==Y[0]==0,'axes')
    T=Counter(x+y for x in X for y in Y)
    require(len(T)==19 and T[X[-1]]==T[Y[-1]]==1 and X[-1]!=Y[-1],'corners')
    require(sorted(T)==[z*scale for z in t['sums']],'sum set')
    a,b=t['unitsX'],t['unitsY']
    for i,x in enumerate(X):
        for j,y in enumerate(Y):require((T[x+y]==1)==bool(a[i]*b[j]),'unit mask')
    pos={z:h for h,z in enumerate(sorted(set(T)-{X[-1],Y[-1]}))}
    env=[None]
    for tag,*args in names[1:]:
        if tag=='a':env.append(bool(a[args[0]]))
        elif tag=='b':env.append(bool(b[args[0]]))
        elif tag=='ge':
            i,j,h=args;env.append(h<=pos[X[i]+Y[j]])
        else:
            require(tag=='e','unknown atom')
            i,j,k,l=args;env.append(X[i]+Y[j]==X[k]+Y[l])
    return env

def check_linear(names,cl,r,c,weights,order):
    side=Counter()
    for v,w in zip(cl,weights):
        tag,i,j,k,l=names[abs(v)]
        require(tag=='e' and i<k<r and l<j<c,'linear incidence')
        side[i]+=w;side[r+j]+=w;side[k]-=w;side[r+l]-=w
    for a,b in order:
        require(0<=a<b<r+c and (a<r)==(b<r),'strict increment')
        side[a]-=1;side[b]+=1
    require(not any(side.values()),'unbalanced sum')
    pos=[w for v,w in zip(cl,weights) if w and v>0]
    require((len(pos)==1 and not order) or (not pos and bool(order)),'strictness')

def run_table(t,data):
    env=interpret(t,data['names'],1)
    require(env==interpret(t,data['names'],10**80+31),'dilation')
    violations=[]
    for cid,rule,cl in data['base']:
        if not any(env[abs(x)]==(x>0) for x in cl):
            require(rule[0] in ('weight','square','parallel'),'a geometric root fails')
            violations.append([cid,rule[0]])
    require(violations,'the table escaped the certificate')
    return violations

def bad(fn):
    try:fn()
    except (ValueError,KeyError,IndexError):return 1
    raise ValueError('accepted damaged control')

def measure():
    inp=json.loads((ROOT/'evidence/initial.json').read_bytes())
    require(PARENT==inp['parent'] and [(t['r'],t['c']) for t in inp['pairs']]==PAIRS,'size list')
    meta=json.loads((ROOT/'evidence/traces.json').read_bytes())
    tables=json.loads((ROOT/'evidence/tables.json').read_bytes())
    require(len(tables)==16 and len(meta['table'])==len(PAIRS)==18,'input counts')
    aggregate=Counter();reports=[];neg=Counter();coefs=Counter()
    for (r,c),row in zip(PAIRS,meta['table']):
        f=ROOT/'evidence/traces'/row['name'];raw=f.read_bytes()
        require(digest(raw)==row['sha256'],'trace digest')
        data=json.loads(gzip.decompress(raw))
        require((data['r'],data['c'],data['K'])==(r,c,19),'parameters')
        steps=verify(data)
        stats=Counter(rule[0] for _,rule,_ in data['base'])
        figures=dict(roots=len(data['base']),lin=stats['lin'],steps=steps,hints=sum(len(v[2]) for v in data['steps']))
        require(all(row[k]==v for k,v in figures.items()),'row figures')
        aggregate.update(figures)
        used={data['steps'][-1][0]}
        for i,_,refs in reversed(data['steps']):
            require(i in used,'unused step');used.update(refs)
        require(len(used)==steps+figures['roots'],'unused root')
        first=True
        root_check=checker(data)
        mutate=True
        for i,rule,cl in data['base']:
            root_check(rule,cl)
            if mutate and rule[0]=='same':
                mutate=False
                neg['weakened_antecedent']+=bad(lambda:root_check(rule,cl[:-1]))
            if rule[0]!='lin':continue
            require(cl==rule[1],'linear clause binding')
            w,order=recipe(data['names'],cl,r,c)
            check_linear(data['names'],cl,r,c,w,order)
            coefs[str(sum(map(abs,w)))]+=1
            if first:
                first=False
                neg['integer_weight']+=bad(lambda:check_linear(data['names'],cl,r,c,[w[0]+1]+w[1:],order))
        i,empty,hints=data['steps'][-1]
        require(empty==[] and hints,'terminal')
        neg['unknown_hint']+=bad(lambda:verify(dict(data,steps=[[i,[],[0]]])))
        neg['removed_conflict']+=bad(lambda:verify(dict(data,steps=[[i,[],[]]])))
        j,t,cl=data['base'][0]
        neg['duplicate_literal']+=bad(lambda:verify(dict(data,base=[[j,t,cl+[cl[0]]]])))
        linked=[]
        for z,record in enumerate(tables):
            if (record['r'],record['c'])!=(r,c):continue
            table=record['table']
            hits=run_table(table,data)
            t=dict(table,unitsX=[0]+table['unitsX'][1:])
            neg['bad_unit_mask']+=bad(lambda:interpret(t,data['names'],1))
            p=5 if table['obstruction'] is None else 0
            require(any(name==('square' if p else 'weight') for _,name in hits),'unexpected weight cut')
            linked.append(dict(index=z,pattern=p,blocked_by=hits))
        require([[v['index'],v['pattern']] for v in linked]==inp['pairs'][len(reports)]['table_pattern'],'R31 linkage')
        reports.append(dict(r=r,c=c,origins=stats,R31=linked,**figures))
    require(dict(aggregate)==meta['total'],'totals')
    return dict(source=digest(Path(__file__).read_bytes()),parent=PARENT,totals=aggregate,
                sectors=reports,damaged_rejected=neg,multiplicity_l1=coefs,scale=10**80+31)

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--r31-source',type=Path)
    parser.add_argument('--record',action='store_true')
    a=parser.parse_args()
    if a.r31_source:
        target=ROOT/'evidence/tables.json';check=geometry(a.r31_source.read_bytes())
        if target.exists():require(json.loads(target.read_bytes())==check,'derived R31 tables')
        elif a.record:save(target,check)
    result=measure()
    dest=ROOT/'evidence/controls.json'
    if a.record and not dest.exists():save(dest,result)
    else:require(json.loads(dest.read_bytes())==result,'changed controls')
    print(result['totals'],result['damaged_rejected'])
