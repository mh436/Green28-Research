"""Exploratory search only, with the same discovery dependencies as search.py.
Pass selected sizes such as 4,8 5,7 6,6 on the command line.
Omit the two off-diagonal unit corners from the rank domain.
The released refutations do not rely on these smaller counts.
"""
from pathlib import Path
import sys,time,json,gzip
root=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(root/'scripts'))
sys.path.insert(0,str(root.parent/'Green28-Research/.tools/r02-pylibs'))
import search, discover as d
from collections import Counter
class Small(d.Formula):
    def rank_clauses(self):
        good=lambda z: z not in {(0,self.c-1),(self.r-1,0)}
        cells,pairs=self.cells,self.cell_pair
        self.cells=[z for z in cells if good(z)]
        self.cell_pair={v:(a,b) for v,(a,b) in pairs.items() if good(a) and good(b)}
        d.CAP=16
        # compact rank masks skip off-diagonal unit corners
        self.ranks()
        d.CAP=18
        self.cell_pair=pairs
        self.cells=cells
    def ranks(self):
        slack=CAP+1-self.r-self.c
        def threshold(z,h):
            if h<=sum(z):return True
            if h>sum(z)+slack:return False
            return self.atom(("ge",*z,h))
        def simplify(origin,terms):
            clause=[]
            for sign,value in terms:
                if type(value) is bool:
                    if value==(sign==1):return
                else:
                    clause.append(sign*value)
            if not any(-v in clause for v in clause):
                self.add(origin,list(dict.fromkeys(clause)))
        for z in self.cells:
            i,j=z
            for h in range(i+j,i+j+slack+1):
                simplify(("nest",z,h),[(-1,threshold(z,h+1)),(1,threshold(z,h))])
                for w in [(i+1,j),(i,j+1)]:
                    if w in self.cells:
                        simplify(("advance",z,w,h),[(-1,threshold(z,h)),(1,threshold(w,h+1))])
        for e,(z,w) in self.cell_pair.items():
            for h in range(min(sum(z),sum(w)),max(sum(z),sum(w))+slack+2):
                for a,b in [(z,w),(w,z)]:
                    simplify(("eqge",e,a,b,h),[(-1,e),(-1,threshold(a,h)),(1,threshold(b,h))])
                simplify(("same",e,z,w,h),[(1,e),(-1,threshold(z,h)),(1,threshold(z,h+1)),
                                                (-1,threshold(w,h)),(1,threshold(w,h+1))])


for arg in sys.argv[1:]:
 r,c=map(int,arg.split(','))
 old=json.loads(gzip.decompress((root/'evidence'/f'{r:02}-{c:02}-k18.json.gz').read_bytes()))
 f=Small(r,c)
 for _,rule,clause in old['base']:
    if rule[0] not in ('lin','parallel','weight'):continue
    cl=[(1 if v>0 else -1)*f.identifiers[tuple(old['names'][abs(v)])] for v in clause]
    f.add(("lin",cl) if rule[0]=='lin' else rule,cl)
 start=time.monotonic()
 try:
    d.discover(f,35)
    cert=d.trimmed_trace(f,root.parent/'Green28-Research/.tools/lean-4.12.0-windows/bin/cadical.exe')
    search.verify(cert)
    print(arg,len(cert['base']),len(cert['steps']),sum(len(x[2]) for x in cert["steps"]),Counter(q[1][0] for q in cert["base"]),round(time.monotonic()-start,2),flush=True)
 except Exception as ex:print(arg,ex,flush=True)
