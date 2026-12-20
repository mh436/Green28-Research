import json
from collections import Counter
# Bit offsets are 0, e, S, 2e, S+e, 2S. v=2g+delta. n=4g+j with 0 <= j < delta.
T={m:tuple((m&i).bit_count() for i in [7,26,52]) for m in range(64)}
T={m:t for m,t in T.items() if max(t)<=1}
F={m:sum(t) for m,t in T.items()}
G={m:(m&37).bit_count() for m in T}
lo=[m for m in T if G[m]<=1 and (F[m]!=1 or G[m])]
def start():
 for I in lo:
  if F[I]>1:continue
  for B in T:
   if B&I or F[B]!=2*F[I] or G[B]<G[I]:continue
   for E in lo:
    for D in T:
     if E&D or G[D]<G[E]:continue
     ld=G[D]-G[E]
     for C in T:
      if C&(I|D) or G[C]<ld:continue
      lc=G[C]-ld
      for A in T:
       if A&(B|I|C) or F[A]!=2*F[C]+2*F[I]-3*F[D]+4*F[E]:continue
       la=G[A]-lc-G[I]
       if la<0 and not (la==-1 and lc>0 and G[D]):continue
       for N in T:
        if N&(A|B) or F[N]!=F[C]+2*F[I]-2*F[D]+3*F[E]:continue
        ln=G[N]-la-G[B]+G[I]
        word=N,A,B,C,D,E,I
        if any(sum(k*T[z][i] for k,z in zip((1,-1,-1,1,-1,1,2),word)) for i in range(3)):continue
        yield word,(ln,la,G[C],G[B]-G[I],ld,lc)
def audit():
 words=list(start())
 hist=Counter(k[0] for w,k in words)
 bad=[w for w,k in words if k[0]<=-2]
 assert len(words)==133 and min(hist)==-2 and len(bad)==6
 assert all(w[5] in (2,4,16) and w[1] in (33,41) and w[2]==w[6]==0 for w in bad)
 assert all(k[1]==2 and k[5]==0 for w,k in words if k[0]==-2)
 return {"order":"N,A,B,C,D,E,I","bit_order":"0,e,S,2e,e+S,2S",
  "empty_restriction_count":len(words),"L_N_histogram":dict(sorted(hist.items())),
  "L_N_minus_two":[[format(m,'06b')[::-1] for m in w] for w in bad]}
if __name__=='__main__':
 print(json.dumps(audit(),indent=2))
