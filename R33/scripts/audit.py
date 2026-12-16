"""Emit the R33 theorem types and transitive checks. No compiler invocation."""
import re
from check import ROOT
from controls import PAIRS
PROOFS=['Packed33','Integer33','Rules33','Nineteen33']
HISTORY=[]
PREVIOUS=['Green28R16.reduce_normalized','Green28R16.gridOf','Green28R27.grid_mass',
          'Green28R28.fair_of_support_card_le_eighteen','Green28R31.extract_candidate',
          'Green28R31.prime_of_fair']
DEFS=['Green28.Poly','Green28.Nonneg','Green28.Binary','Green28.Fair','Green28R16.Grid',
      'Green28R27.Mass','Green28R31.Sizes','Green28R31.CoverAt','Green28R33.Keep',
      'Green28R33.slots','Green28R33.level']
def names():
    ans=[]
    for n in PROOFS:
        if n=='Nineteen33':
            ans+=['Green28R16.Case%02dx%02dK19.closed'%(r,c) for r,c in PAIRS]
        prefix='Green28R33.'+('SumProof.' if n in ('Integer33','Rules33') else '')
        ans+=[prefix+s for s in re.findall(r'^theorem (\w+)',(ROOT/'lean'/(n+'.lean')).read_text(encoding='utf8'),re.M)]
    return ans
def content():
    return ('import Nineteen33\n\n'+''.join('#print '+s+'\n' for s in DEFS)+
            ''.join('#check '+s+'\n' for s in PREVIOUS)+
            ''.join(f'#check {s}\n#print axioms {s}\n' for s in names())).encode()
if __name__=='__main__':
    (ROOT/'lean/AuditR33.lean').write_bytes(content())
    print(len(names()),'new transitive axiom queries')
