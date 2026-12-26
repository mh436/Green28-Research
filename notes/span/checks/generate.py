"""Rebuild the human-readable Lean declarations for the interval certificates."""
from pathlib import Path
from fractions import Fraction as F
import json,sys
if not __debug__:raise ValueError('assertions required')
here = Path(__file__).resolve().parent
sys.path.insert(0,str(here/'109'))
from cubic import *
src=here.parent/'lean'
assert src.is_dir()
data=json.loads((here/'cards.json').read_bytes())
assert [d['id'] for d in data]==list(range(8))
ends=list(map(F,['0.7','1','1.4','1.6','1.8','2.3','2.6','3.3']))
plan=[]
def save(m,s):
    if m in plan:raise ValueError(m)
    f=src/(m+'.lean')
    payload=s.strip().replace('\r','').encode('utf8')+b'\n'
    if '--check' in sys.argv:
        assert f.read_bytes()==payload,m
    elif not f.is_file() or f.read_bytes()!=payload:
        f.write_bytes(payload)
    plan.append(m)
def ls(t):return '['+','.join(t)+']'
def val(t):return '⟨'+','.join(map(str,t))+'⟩'
def co(d):
    x=matvec(trans(projection()),[tuple(x) for x in d['score'][0][1:]])
    return [total(x[j] for j,t in enumerate(M) if sum(t)==k) for k in range(4)]
def mat(d):
    m=d['id']
    vals=['  ('+val(r[0])+', '+ls(val(a) for a in r[1:])+')' for r in d['score']]
    return f"def s{m} : Q := [\n"+',\n'.join(vals)+']\n'+f"def v{m} : Lin := "+ls(val(t) for t in co(d))
def endpoints(d):
    lo=F(d['start'])/3
    hi=F(d['end'])/3
    return hi.numerator,lo.numerator,hi.denominator,lo.denominator
def tags(d):
    p,q,r,s=endpoints(d)
    i=d['id']
    top=f'theorem end{i} : negative v{i} {p} {q} {r} {s} = true := by rfl'
    if i==6:top+=f'\ntheorem last6 : negative v6 {q} {p} {s} {r} = true := by rfl'
    return f'theorem bal{i} : balanced s{i} v{i} = true := by rfl\n'+top
def wrap(imports,content):
    return ''.join('import '+v+'\n' for v in imports)+"""
namespace G103.Algebra.Zones109
set_option maxRecDepth 12000
set_option maxHeartbeats 22000000

"""+content+'\nend G103.Algebra.Zones109\n'
def block(d,j):
    i=d['id']
    p=d['params'][j];h=j%2
    n,r,t=p['n'],p['R'],p['depth']
    if j<2:return f'gapZone {n} {r} s{i} {h}'
    return f'litZone {n} {r} {t} s{i} {h}'
def slices(d,j):
    i=d['id']
    if i==0 and j<2:return [-1,0,1]
    if i==6 and j<2:return [0,1]
    if i==6 and j>=2:return [-1,1]
    if i==0 and j==3:return [-1]
    return []
def partition(s):
    if not s:return [('true','')]
    parts=[]
    for a in range(len(s)+1):
        low=f'{s[a-1]} < x' if a else None
        high=f'x ≤ {s[a]}' if a<len(s) else None
        cond=' ∧ '.join(u for u in [low,high] if u)
        parts.append(('decide ('+cond+')',cond))
    return parts
def mk(d,j):
    i=d['id']; b=block(d,j); nm=f'case{i}{j}'
    sl=slices(d,j); pp=partition(sl)
    thms=[]; names=[]
    for num,(test,cond) in enumerate(pp):
        expr='(fun '+('x' if cond else '_')+' => '+test+')'
        tn=nm+'part'+str(num)
        name=f'Zone{i}{j}P{num}R'
        save(name,wrap(['Tilt109R','Sheets109R'],f'theorem {tn} : {b} {expr} = true := by rfl'))
        names.append(name)
        if cond:thms.append((cond,expr,tn))
    covered=f'theorem {nm} : Covered ({b}) := by\n  intro x\n'
    if not sl:covered+=f'  exact ⟨fun _ => true, rfl, {tn}⟩\n'
    else:
        for c,t,k in thms[:-1]:
            covered+=f'  by_cases cut : {c}\n  · exact ⟨{t}, decide_eq_true cut, {k}⟩\n'
        c,t,k=thms[-1]
        covered+=f'  exact ⟨{t}, decide_eq_true (show {c} by omega), {k}⟩\n'
    return names,covered
def assembly():
    im=[];decl=[]
    for d in data:
        for j in range(4):
            n,t=mk(d,j)
            im.extend(n);decl.append(t)
        i=d['id']
        decl.append(f'theorem score{i} {{a : ℝ}} (ha : Root a) : Pass a false s{i} :=\n  passZone ha case{i}0 case{i}1 case{i}2 case{i}3\n')
    save('Pass109R',wrap(im,'\n'.join(decl)))
def check(d):
    i=d['id'];p,q,r,s=endpoints(d);den=p*s-q*r
    extra=(f"""
  by_cases h : {r}*m < {p}*k
  · have h' : {r}*(m:ℝ)<{p}*k := by exact_mod_cast h
    apply negmix ha end{i} _ _ (({s}*(m:ℝ)-{q}*k)/{den}) (({p}*(k:ℝ)-{r}*m)/{den}) <;> norm_num <;> linarith
  · have h' : {r}*(m:ℝ)={p}*k := by exact_mod_cast (show {r}*m={p}*k by omega)
    have kp : 0<(k:ℝ) := by exact_mod_cast hk
    apply negmix ha last{i} _ _ (({p}*(k:ℝ)-{r}*m)/{den}) (({s}*(m:ℝ)-{q}*k)/{den}) <;> norm_num <;> linarith
""" if i==6 else f"""
  apply negmix ha end{i} _ _ (({s}*(m:ℝ)-{q}*k)/{den}) (({p}*(k:ℝ)-{r}*m)/{den}) <;> norm_num <;> linarith
""")
    cmp='≤' if i==6 else '<'
    need=' (hk : 0 < k)' if i==6 else ''
    return f"""theorem deny{i} (ha : Root a) (u : ArrayProof a m k ι){need}
    (lo : {q}*k ≤ {s}*m) (hi : {r}*m {cmp} {p}*k) : False := by
  have left : {q}*(k:ℝ) ≤ {s}*m := by exact_mod_cast lo
  have right : {r}*(m:ℝ) {cmp} {p}*k := by exact_mod_cast hi
  apply obstruction ha u (score{i} ha) bal{i} (by simp)"""+extra
def intervals():
    extra='\n'.join(check(d) for d in data)
    cases=''
    for d in data[:6]:
        i=d['id'];p,q,r,s=endpoints(d)
        cases+=f'    by_cases split{i} : {r}*m < {p}*k\n    · exact deny{i} ha u (by omega) split{i}\n'
    extra+="""
def Counts (m k : ℕ) : Prop :=
  (7*k ≤ 30*m ∧ 10*m ≤ 11*k) ∨ 35*k ≤ 27*m

theorem reject (ha : Root a) (u : ArrayProof a m k ι) (hk : 0<k) (cnt : Counts m k) :
    False := by
  rcases cnt with ⟨left,right⟩ | high
  ·
"""+cases+"""    exact deny6 ha u hk (by omega) right
  · by_cases orig : 4*k ≤ 3*m
    · exact high_slope ha u hk orig
    · exact deny7 ha u high (by omega)
"""
    save('Intervals109R',wrap(['Pass109R','Balanced109R','Closed103'],'variable {a : ℝ} {m k : ℕ} {ι : Type*}\n\n'+extra+'\n#print Counts\n#check reject\n#print axioms reject'))
for i,d in enumerate(data):
    assert (F(d['start']),F(d['end']))==((ends[i],ends[i+1]) if i<7 else (F(35,9),F(4)))
save('Sheets109R',wrap(['Balance103','Mix103'],'\n\n'.join(mat(d) for d in data)))
save('Balanced109R',wrap(['Sheets109R'],'\n\n'.join(tags(d) for d in data)))
assembly()
intervals()
index=here/'plan.json'
out=(json.dumps(plan,indent=1)+'\n').encode()
if '--check' in sys.argv:
    assert index.read_bytes()==out
else:index.write_bytes(out)
print('Verified' if '--check' in sys.argv else 'Generated',len(plan),'weighted interval modules')
