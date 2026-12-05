"""Two exact support products testing the strict upper endpoint of a single-row read."""
import argparse
from collections import defaultdict
import json
from pathlib import Path

def fourth_zero(g):
    p, b = g+1, g+4
    d, shift = 2*g+5, 3*g+5
    left = [0, d-4, shift+p]
    right = [0, 4, b]
    pairs=defaultdict(list)
    for i in left:
        for j in right:
            pairs[i+j].append([i,j])
    if any(len(v)!=1 or d<n<shift for n,v in pairs.items()):
        raise ValueError("Not a binary product with the specified gap")
    if p+b!=d or not (left[1]<=d and shift<=left[1]+b) or d not in pairs or shift not in pairs:
        raise ValueError("Degree, crossing or block endpoint mismatch")
    n=g+p
    offset=n-b
    if offset in left or pairs[n]!=[[n,0]]:
        raise ValueError("The intended shortcut did not fail")
    return dict(g=g,p=p,b=b,d=d,L=shift,A=left,B=right,product_support=sorted(pairs),
                crossing_row=left[1],n=n,offset_from_b=offset,positive_pairs=pairs[n],
                f_n=1,a_offset=0)

def data():
    return {"six_contact":fourth_zero(6),"lower_gap_control":fourth_zero(5),
            "scope":"Both are binary actual crossings. The first tests f_(b+3)=a_3 at g=6; the second tests f_(b+2)=a_2 at g=5."}

if __name__=="__main__":
    cli=argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--out",type=Path)
    args=cli.parse_args()
    result=json.dumps(data(),indent=2)+"\n"
    if args.out:
        args.out.write_bytes(result.encode())
    else:
        print(result,end="")
