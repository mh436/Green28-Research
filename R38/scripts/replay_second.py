"""Optional second prefix check. The full run is slower than archive.py."""
import sys,json
from rows import ROOT,require,compute
from cover import replay

def main(ps):
    prior=json.loads((ROOT/'evidence/second.json').read_bytes())
    require([d['p'] for d in prior]==list(range(6,13)),'second record')
    R=compute()['4']['rows']
    for p in ps:
        require(6<=p<=12,'only p=6..12')
        v=replay(p,R)
        recorded=prior[p-6]
        found=dict(p=p,visits=sum(v['counts']),longest=v['last'],
                   surviving=v['counts'][-1],stop_length=4*p+1)
        require(recorded==found,'mismatch p='+str(p))
        print(found,flush=True)
if __name__=='__main__':main(list(map(int,sys.argv[1:])) or range(6,13))
