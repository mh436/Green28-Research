"""Run the two finite checks and compare their canonical list of candidates."""
from pathlib import Path
import json,sys,time
if not __debug__:raise RuntimeError
p=Path(__file__).resolve().parent
sys.path.insert(0,str(p))
import short, four, crosscheck
def run():
    t=time.monotonic()
    u=short.check(36,report=False)
    print('direct enumeration complete',u['checked'],flush=True)
    assert (u['runs'],u['checked'])==(1912,27386)
    v=crosscheck.replay(36)
    assert (u['checked'],u['models'])==v[:2]
    w=four.check(48)
    assert w['counts'][0]==102781 and not w['counts'][3]
    y=crosscheck.replay(48,k4=True)
    print('total elapsed seconds',round(time.monotonic()-t,2))
    return dict(unrestricted=u,alternate=v,four=w,alternate_four_after_extra_filters=y)
if __name__=='__main__':
    r=run()
    dest=p/'finite.json'
    b=(json.dumps(r,indent=1)+'\n').encode()
    if '--record' in sys.argv:dest.write_bytes(b)
    else:assert dest.read_bytes()==b
    print('finite counts and exact digests agree')
