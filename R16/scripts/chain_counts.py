"""Count unit masks passing the necessary path bound; no exponent or weight discretization."""
from itertools import product
import json

def masks(size):
    for inside in product((0,1), repeat=size-2):
        if 0 in inside:
            yield (1, *inside, 1)

def path_bound(left, right):
    # A maximal monotone path has predecessor directly above or to the left.
    best = [0] * (len(right)+1)
    for a in left:
        for j,b in enumerate(right):
            best[j+1] = max(best[j], best[j+1]) + int(a*b == 0)
    return sum(left)*sum(right) + best[-1]

def counts(cap=16):
    result = []
    for r in range(3,(cap+1)//2+1):
        for c in range(r,cap+2-r):
            basic = filtered = 0
            for left,right in product(masks(r),masks(c)):
                if sum(left)*sum(right)+1 <= cap:
                    basic += 1
                    filtered += path_bound(left,right) <= cap
            result.append(dict(r=r,c=c,unit_product_test=basic,unit_plus_path_test=filtered))
    return dict(cap=cap,initial=sum(x["unit_product_test"] for x in result),
                retained=sum(x["unit_plus_path_test"] for x in result),by_size=result)

if __name__=="__main__":
    print(json.dumps(counts(),indent=2))
