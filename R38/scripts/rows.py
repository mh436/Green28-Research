"""R38: exhaustive single-fiber counts in Z[a], no prescribed row length."""
from pathlib import Path
import json
ROOT=Path(__file__).resolve().parents[1]
WORDS={4:"0u..u.*a..a*xhaahjhjhh",5:"0u..u.*a..a.x....*jhaahj"}
def require(ok,msg):
    if not ok:raise ValueError(msg)
def run(i):
    weights=[[1,0,0],[1,-1,0],[-1,0,2],[0,0,1] if i==4 else [1,-1,1]]
    weights+=[[z,x,y-z] for x,y,z in weights]
    costs=[100*x+75*y+57*z for x,y,z in weights]
    require(min(costs)>0,"positive separator")
    def row(m):
        return [sum(x*y for x,y in zip(m,c)) for c in zip(*weights)]
    out=[]
    def walk(m,budget):
        if len(m)==8:
            if not budget and row(m)==[1,0,0]:out.append(m)
            return
        w=costs[len(m)]
        for n in range(1+budget//w):walk(m+[n],budget-n*w)
    walk([],100)
    word=WORDS[i]
    code={k:v for k,v in zip("0.uah*xj",[(0,0),(None,None),(0,None),(1,None),(None,1),(1,1),(None,3),(None,2)])}
    counts=[]
    for t in range(2*len(word)-1):
        cur=[0]*8
        for j in range(max(t-len(word)+1,0),min(t+1,len(word))):
            a,b=code[word[j]][0],code[word[t-j]][1]
            if a is not None and b is not None:cur[4*a+b]+=1
        if any(cur) and cur not in out:break
        counts.append(int(any(cur)))
    require(t==len(word),"prefix")
    return dict(weights=weights,costs=costs,rows=out,longest=max(map(sum,out)),word=word,
                prefix=counts,bad=t,bad_coordinate=row(cur))
def compute():return {str(i):run(i) for i in WORDS}
if __name__=="__main__":print(json.dumps(compute(),indent=1))
