"""Exact polynomial and prefix checks for R21. Python standard library only."""
import json
from pathlib import Path
import subprocess
import sys
from cubic_rows import check as check_cubic_rows
from tempfile import TemporaryDirectory

ROOT = Path(__file__).resolve().parents[1]


def add(p, q):
    n = max(len(p), len(q))
    v = [(p[i] if i < len(p) else 0) + (q[i] if i < len(q) else 0) for i in range(n)]
    while v and v[-1] == 0:
        v.pop()
    return v


def mul(p, q):
    if not p or not q:
        return []
    out = [0] * (len(p) + len(q) - 1)
    for i, a in enumerate(p):
        for j, b in enumerate(q):
            out[i+j] += a*b
    return add(out, [])


def shift(p, k, sign=1):
    return [0]*k + [sign*a for a in p] if p else []


def norm_mask(minimal, p, t):
    # Homogeneous Horner evaluation with integer coefficient lists in X.
    n = len(minimal)-1
    h = [minimal[0]]
    power = [1]
    for i in range(1, n+1):
        power = mul(power, p)
        h = add([minimal[i]*a for a in power], shift(h, t, -1))
    return h


def quotient_cubic(p, t, T, Q, D):
    # Three coordinates of B in the formal basis 1,u,u^2.
    v0 = add(add(mul(p, p), shift(p, t, T)), shift([Q], 2*t))
    v1 = add(shift([1], 2*t, -T), shift(p, t, -1))
    v2 = shift([1], 2*t)
    return [mul(v, D) for v in (v0, v1, v2)]


def measure():
    norm_checks = 0
    identity_checks = 0
    for p in ([1,0,1,0,0,1], [1,1,0,0,1], [1,0,0,0,0,1], [1,1,1,0,1,0,1]):
        d = len(p)-1
        for t in range(1, d):
            if p[t]:
                continue
            for m in ([-1,1,0,1], [-1,2,-1,1], [2,-3,1,0,1], [-2,-1,1,0,2,1]):
                h = norm_mask(m, p, t)
                assert h[0] == h[-1] == 1 and len(h)-1 == d*(len(m)-1)
                assert h[::-1] == norm_mask(m, p[::-1], d-t)
                norm_checks += 1
                if len(m) != 4:
                    continue
                N,Q,T = -m[0],m[1],-m[2]
                for D in ([1], [1,0,-2,1], [1,-2,3,0,-1,1]):
                    a,b,c = quotient_cubic(p,t,T,Q,D)
                    # Multiply by P+uX^t, using u^3 = T u^2 - Q u + N.
                    assert add(mul(p,a),shift(c,t,N)) == mul(h,D)
                    assert add(add(mul(p,b),shift(a,t)),shift(c,t,-Q)) == []
                    assert add(add(mul(p,c),shift(b,t)),shift(c,t,T)) == []
                    assert c == shift(D,2*t)
                    identity_checks += 1
    h = norm_mask([-1,1,0,1],[1,0,1,0,0,1],3)
    D = [1,0,-2,1]
    exact = mul(h,D)
    assert h[2] == 3 and exact[2] == 1 and h[2]*1 + D[2] == 1
    assert mul(h,[1])[2] == 3
    reviewed = {}
    for case in ("five-values-controls","trinomial18-controls"):
        base = "Green28-R21-"+case
        with TemporaryDirectory() as tmp:
            script = Path(tmp)/(base+".py")
            script.write_bytes((ROOT/"review"/script.name).read_bytes())
            subprocess.run([sys.executable,"-X","utf8","-S","-B",str(script)],
                           capture_output=True, check=True)
            got = json.loads(script.with_suffix(".json").read_bytes())
        reference = json.loads((ROOT/"review"/(base+".json")).read_bytes())
        assert got == reference
        reviewed[case] = got["outcomes"] if case.startswith("five") else got["forced_support_size_at_least"]
    return {"homogeneous_reversals":norm_checks,"cubic_coordinate_products":identity_checks,
            "first_positive_mask":{"alpha":2,"t":3,"H_alpha":h[2],"D_alpha":D[2],"F_alpha":exact[2],
                                   "F_alpha_without_binary_row":mul(h,[1])[2]},
            "review_controls":reviewed,
            "cubic_rows":check_cubic_rows(json.loads((ROOT/'review/Green28-R21-cubic-rows.json').read_bytes()))}


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Use Python with assertions enabled.")
    print(json.dumps(measure(),sort_keys=True,indent=2))
