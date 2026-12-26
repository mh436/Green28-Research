"""Give exact weighted rows and their 28 grouped inner products to the kernel."""
from pathlib import Path
import sys,json
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here/'109'))
from obstruction import verify
if not __debug__:raise RuntimeError
src=here.parent/'lean'
assert src.is_dir()
def save(name,txt):
    f=src/(name+'.lean')
    b=(txt.strip()+'\n').encode()
    if '--check' in sys.argv:assert f.read_bytes()==b
    elif not f.is_file() or f.read_bytes()!=b:f.write_bytes(b)
def write(m,k):
    rows=json.loads((here/f'109/bounded{m}-{k}.json').read_bytes())
    assert verify(rows)[:2]==(m,k)
    den=rows['factor']
    ix=rows['rows']
    exp=[(i,d-i) for d in range(4) for i in range(d,-1,-1)]
    gram={}
    for i,(a,b) in enumerate(exp):
        for j,(c,d) in enumerate(exp):
            key=(a+d,b+c)
            val=sum(r[0]*r[i+1]*r[j+1] for r in ix)
            assert gram.setdefault(key,val)==val
    nm=f'M{m}K{k}'
    body='[\n'+',\n'.join('  ('+str(n)+',⟨'+','.join(map(str,r))+'⟩)' for n,*r in ix)+']'
    gdef='\n'.join(f'| ({p},{q}) => {v}' for (p,q),v in sorted(gram.items()))
    top=f"""import Weighted109R
namespace G103.Algebra.Table109.{nm}
set_option maxRecDepth 6000
set_option maxHeartbeats 8000000

def B : Block := {body}

def G : Exp → ℤ
{gdef}
| _ => 0

def multiplier : ℤ := {den}

theorem pos : 0 < multiplier := by decide
theorem rows : B.all (fun x => good x.2) = true := by rfl
def test := line {m} {k} multiplier G B
"""
    for i,(p,q) in enumerate(exp):
        top+=f'theorem r{i} : test ({p},{q}) = true := by rfl\n'
    top+="""
theorem balanced : exps.all test = true := by
  simp only [exps,List.all_cons,List.all_nil,r0,r1,r2,r3,r4,r5,r6,r7,r8,r9]
  <;> rfl
"""
    top+=f"""
theorem exists_array {{a : ℝ}} (ha : Root a) :
    ∃ A : ArrayProof a {m} {k} ℕ, ∀ i ∈ A.T, 2*(A.D i).w a ≤ 3*(1+a^2) :=
  realise (G:=G) ha pos rows balanced

end G103.Algebra.Table109.{nm}
#check G103.Algebra.Table109.{nm}.exists_array
#print axioms G103.Algebra.Table109.{nm}.exists_array
"""
    save('Tab'+nm+'R',top)
for m,k in [(5,4),(7,6),(2,12)]:write(m,k)
print('Validated three integer arrays against the explicit row, total and product conditions.')
