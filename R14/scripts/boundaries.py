"""Dense integer controls for the smallest examples and two easy endpoint mistakes."""
import argparse
import json
from pathlib import Path

def word(indices):
    return [int(i in indices) for i in range(max(indices)+1)]
def coeff(a,i):
    return a[i] if 0<=i<len(a) else 0
def mul(a,b):
    return [sum(x*coeff(b,n-i) for i,x in enumerate(a)) for n in range(len(a)+len(b)-1)]
def support(a):
    return [i for i,x in enumerate(a) if x]
def require(test,why):
    if not test:
        raise ValueError(why)
def make_case(g,p,q,r,si,sj):
    A,B=word(si),word(sj)
    F=mul(A,B)
    d,L,n=2*g+5,3*g+5,g+5
    require(len(A)-1==L+p and len(B)-1+p==d and max(F)==1 and not any(F[d+1:L]),"Frame mismatch")
    require((d-max(support(A[:d+1])),d-max(support(A[::-1][:d+1])))==(q,r),"Actual widths differ")
    require(d-q+len(B)-1>=L and F[d]==F[L]==1,"Missing crossing or endpoint")
    def edges(U,V,width):
        return [coeff(mul(U,V),n),coeff(mul(U[:p+1],V[:width+1]),n)]
    H=B[len(B)-1-r:]
    D=A[L:]
    return dict(g=g,p=p,q=q,r=r,A=si,B=sj,occupied_product=support(F),
                front_window_and_rectangle=edges(A,B,q),back_window_and_rectangle=edges(A[::-1],B[::-1],r),
                suffix_H0=H[0],suffix_D_first=min(support(D)),suffix_T_at_first=coeff(mul(D,H),min(support(D))))

def data():
    a=make_case(13,5,12,0,[0,5,18,19,49],[0,6,26])
    b=make_case(18,13,5,5,[0,6,36,65,72],[0,5,23,28])
    z=make_case(7,6,5,1,[0,14,26,32],[0,5,13])
    require(a["front_window_and_rectangle"]==[1,0] and b["front_window_and_rectangle"]==b["back_window_and_rectangle"]==[1,0],"Expected endpoint difference")
    require((b["suffix_D_first"],b["suffix_H0"],b["suffix_T_at_first"])==(6,1,1),"Positive-degree first occupied term missing")
    require(z["suffix_H0"]==0 and z["front_window_and_rectangle"]==[0,0],"Empty contact mismatch")
    k=11
    V=word([0,2*k-5])
    shift=3*k-10
    F=[coeff(V,i)+coeff(V,i-shift) for i in range(len(V)+shift)]
    low=V[:k+1]; high=V[k-5:]
    require(support(low)==[0] and support(high)==[k] and high[0]==0 and support(F)==[0,17,23,40],"First admissible k differs")
    h=a["g"]-5
    # The coefficient of X^h P at zero is zero; truncated natural subtraction
    # would instead read P at zero and would change the reconstructed J_0.
    P=word(a["A"])[:a["p"]+1]
    require((coeff([0]*h+P,0),coeff(P,max(0,0-h)))==(0,1),"Missing shift control")
    return {"long_contact":a,"double_contact":b,"empty_contact":z,
            "minimum_k":{"k":k,"low_support":support(low),"high_support":support(high),
                         "high_constant":high[0],"product_support":support(F)},
            "shift_control":{"h":h,"n":0,"shifted_coefficient":0,"index_after_truncated_subtraction":0,
                             "coefficient_at_that_index":P[0]}}
if __name__=="__main__":
    cli=argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--out",type=Path)
    args=cli.parse_args()
    raw=json.dumps(data(),indent=2)+"\n"
    if args.out: args.out.write_bytes(raw.encode())
    else: print(raw,end="")
