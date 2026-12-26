"""Generate a types and axioms audit from all supplemental theorem names."""
import sys,re
from pathlib import Path
if not __debug__:raise RuntimeError
here=Path(__file__).resolve().parent
import json
records=json.loads((here.parent/'logs'/'build.json').read_bytes())
files=sorted(here.parent/'lean'/(name+'.lean') for name,rec in records['modules'].items() if rec['group']=='R109+')
names=[]
for f in files:
    if not f.stem.endswith('R') or f.stem=='Audit109R':continue
    s=f.read_text('utf8')
    ns='.'.join(re.findall(r'^namespace (\S+)',s,re.M))
    assert ns.startswith('G109Audit') or ns.startswith('G103.Algebra.'),f.name
    found=re.findall(r'^(?:theorem|lemma) (\S+)',s,re.M)
    names.extend(ns+'.'+q for q in found)
assert len(set(names))==len(names)
s='''import Small109R
import Front109R
import Barrier109R
set_option pp.funBinderTypes true
#print G108.Bounds
#print G108.Conclusion
#print G103.Algebra.Zones109.Counts
#print G109Audit.Remaining
#print G109Audit.Residual
#print G109Audit.Shape
#print G109Audit.ShapeFive
#print G109Audit.Advance
#print G109Audit.Frontier
#print G109Audit.Model
'''
for n in names:
    s+=f'#check {n}\n#print axioms {n}\n'
b=s.encode('utf8')
f=here.parent/'lean'/'Audit109R.lean'
if '--check' in sys.argv:assert f.read_bytes()==b
else:f.write_bytes(b)
print('supplemental theorem checks:',len(names))
