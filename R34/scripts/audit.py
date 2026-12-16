"""Emit the actual R34 declarations, types, and transitive axiom queries."""
import re
from check import ROOT

PROOFS=['Prefix34','Letters34','Walk34','RealLetters34','Coordinates34',
        'Bridge34','Cubic34','Pilot34','Registry34','Contact34','DoubleMass34',
        'EarlyUnits34','CubicTables34']
HISTORY=['Green28.binary_cofactor','Green28.one_pair','Green28.coeff_bound',
         'Green28.raise_down','Green28.cut_mul','Green28.coeff_down']
DEFS=['Green28.Poly','Green28.Nonneg','Green28.Binary']+[
     'Green28R34.'+s for s in ('Row','Letter','alphabet','D','T','Fits','Cubic',
          'Independent3','LeftSet','RightSet','Listed','rootCheck','screen','Trace','System34')]
def names():
    result=[]
    for n in PROOFS:
        code=(ROOT/'lean'/(n+'.lean')).read_text(encoding='utf8')
        tail=re.findall(r'^theorem ([^\s(]+)', code, re.M)
        assert len(tail)==len(re.findall(r'\b(?:theorem|lemma)\s',code))
        result.extend('Green28R34.'+s for s in tail)
    assert len(result)==len(set(result))
    return result
def content():
    return ('import CubicTables34\n\n'+''.join('#print '+s+'\n' for s in DEFS)+
            ''.join('#check '+s+'\n' for s in HISTORY)+
            ''.join(f'#check {s}\n#print axioms {s}\n' for s in names())).encode()
if __name__=='__main__':
    (ROOT/'lean/AuditR34.lean').write_bytes(content())
    print(len(names()),'new transitive axiom queries')
