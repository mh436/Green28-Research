"""Exact early convolution and formal division controls for the R25 overlap."""
from collections import Counter
from itertools import product
from math import comb
from pathlib import Path
from random import Random
import json
import subprocess
import sys


def read(word, index):
    return word[index] if 0 <= index < len(word) else 0


def divide(word, mask):
    result = []
    for i, value in enumerate(word):
        result.append(value - sum(read(result, i-p) for p in mask if p))
    return result


def low_words(a, r, mask, end=None):
    """The two evaluations of b_i at u=0,1 determine each affine prefix here."""
    if end is None:
        end = 2*a
    b0, b1, f = [1], [1], [1]
    def extend(i):
        if i > end:
            yield b0[:], b1[:], f[:]
            return
        h0 = sum(read(b0, i-p) for p in mask if p)
        h1 = sum(read(b1, i-p) for p in mask if p) + read(b1, i-r)
        for fi in (0,1):
            x, y = fi-h0, fi-h1
            if min(x,y)<0 or max(x,y)>1 or (i==r and (x,y)!=(1,0)):
                continue
            f.append(fi); b0.append(x); b1.append(y)
            yield from extend(i+1)
            f.pop(); b0.pop(); b1.pop()
    yield from extend(1)


def contact_reductions():
    """Direct integer divisions at both positions in algebraic layer n."""
    matrix = Counter()
    for a in range(1, 4):
        r = 2*a
        free = [p for p in range(a+1, 3*a) if p != r]
        for flags in product((0, 1), repeat=len(free)):
            mask = [0, a]+[p for p, used in zip(free, flags) if used]
            positive = mask[1:]
            for lo, hi, f in low_words(a, r, mask, 3*a):
                if (lo[3*a], hi[3*a]) != (0, 1):
                    continue
                mass = sum(read(lo, 3*a-p-v) for p in positive for v in positive)
                assert f[3*a] == 1
                assert sum(read(f, 3*a-p) for p in positive) == 1+mass
                assert sum(read(f, 3*a-p-v) for p in positive for v in positive) == 1+mass
                powers = [f]
                for _ in range(14):
                    powers.append(divide(powers[-1], mask))
                for n in range(4, 13):
                    for trace in (0, 1):
                        first = powers[n][r]-trace*powers[n+1][0]
                        second = powers[n][3*a]-trace*powers[n+1][a]
                        assert first == 1+comb(n, 2)-trace
                        assert second == 1+comb(n, 2)*mass-comb(n+1, 3)-n*(1-trace)
                        matrix[mass] += 1
    assert matrix
    return {str(k): v for k, v in sorted(matrix.items())}


def sparse_controls():
    """Construct short integer words and compare recurrence with all selected coefficients."""
    counts = Counter()
    rng = Random(250625)
    for r in range(3, 15):
        for d in range(r+1, 2*r):
            if 3*r == 2*d:
                continue
            for j in range(4):
                if j*r >= 2*d:
                    continue
                zeros = {d-r} | {h*r-d for h in (1,2,3) if h*r<2*d}
                zeros.update(2*d-h*r for h in range(j+1, 4))
                ones = {0, d, 2*d} | {h*r for h in range(1,4)}
                if j:
                    ones.add(2*d-j*r)
                if zeros & ones:
                    continue
                end = 7*r+2*d
                f = [int(i in ones) if i in zeros | ones else rng.randrange(2) for i in range(end+1)]
                polys = []
                for i, fi in enumerate(f):
                    row = [fi]+[0]*(i//r)
                    if i>=r:
                        for l, c in enumerate(polys[i-r]):
                            row[l+1] -= c
                    if i>=d:
                        for l, c in enumerate(polys[i-d]):
                            row[l] -= c
                    polys.append(row)
                for k in range(1,8):
                    c = polys[k*r+2*d]
                    assert not any(c[k+j+1:])
                    assert c[k] == (-1)**k*(1+comb(k+1,2))
                    if j:
                        assert c[k+j] == (-1)**(k+j)
                        assert polys[(k+j)*r][k] == (-1)**k
                    counts[j] += 1
    assert set(counts) == set(range(4))
    return {str(k): v for k, v in sorted(counts.items())}


def reviewer_controls():
    directory = Path(__file__).resolve().parents[1] / "review"
    results = {}
    for group in ("three-columns-controls", "cloud-controls"):
        path = directory / ("Green28-R25-"+group+".py")
        out = subprocess.check_output([sys.executable, "-X", "utf8", "-S", "-B", str(path)])
        actual = json.loads(out)
        assert actual == json.loads(path.with_suffix(".json").read_bytes())
        results[group] = actual
    return results


def measure():
    counts = Counter()
    first = {}
    exact_reads = 0
    for a in range(2,5):
        for r in range(a+1,2*a+1):
            extra = [i for i in range(a+1,2*a+1) if i != r]
            for choose in product((0,1), repeat=len(extra)):
                mask = [0,a]+[i for i,c in zip(extra,choose) if c]
                for lo,hi,f in low_words(a,r,mask):
                    i = 2*a-r
                    e = lo[i]
                    z = sum(lo[2*a-p] for p in mask if p)
                    assert e==hi[i] and z in (0,1)
                    assert sum(f[2*a-p] for p in mask if p)==1+z
                    assert sum(read(f,2*a-p-q) for p in mask if p for q in mask if q)==1
                    if e: assert f[2*a]==1 and z==0
                    else: assert f[2*a]==lo[2*a]+z==hi[2*a]+z
                    tag = "touch" if r==2*a else "e"+str(e)+"_z"+str(z)
                    counts[tag] += 1
                    powers = [f]
                    for _ in range(9):
                        powers.append(divide(powers[-1],mask))
                    for k in range(1,8):
                        top = powers[k+2][i]
                        below = powers[k+1][2*a]
                        other = powers[k+1][r]
                        assert top==e
                        assert below==f[2*a]-(k+1)*z+comb(k+1,2)
                        if r==2*a:
                            assert i==0 and other==below
                        elif e:
                            assert other==1 and below-other==comb(k+1,2)
                        else:
                            if k>=3: assert below>1
                            if k==2: assert (below==1)==bool(z)
                        if tag not in first:
                            first[tag] = dict(a=a,r=r,mask=mask,f=f,e=e,z=z,k=k,
                                              normalized_high=top,normalized_next=below,tower_next=other)
                        exact_reads += 1
    return dict(local_prefixes=dict(sorted(counts.items())),coefficient_pairs=exact_reads,examples=first,
                two_contact_reductions_by_mass=contact_reductions(), ternary_layers_by_index=sparse_controls(),
                reviewer_replay=reviewer_controls())


if __name__ == "__main__":
    print(json.dumps(measure(),ensure_ascii=False,sort_keys=True,indent=2))
