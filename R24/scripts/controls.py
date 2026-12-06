"""Independent integer and affine prefix checks, together with the two supplied replays."""
from collections import Counter
from itertools import combinations
import json
from pathlib import Path
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]


def read(word, degree):
    return word[degree] if 0 <= degree < len(word) else 0


def product(left, right):
    return [sum(left[j] * right[i - j] for j in range(i + 1))
            for i in range(len(left))]


def quotient(word, unit):
    assert unit[0] == 1
    result = []
    for i, value in enumerate(word):
        result.append(value - sum(unit[j] * result[i - j] for j in range(1, i + 1)))
    return result


def endpoints():
    groups = Counter()
    sample = {}
    for a in range(1, 6):
        for t in range(2 * a, 3 * a):
            for h in range(1, t - a):
                s = t + h
                d = t + s
                end = 3 * t + a
                mask = [int(i in {0, a, d - a, d}) for i in range(end + 1)]
                powers = [[1] + [0] * end]
                for _ in range(4):
                    powers.append(product(powers[-1], mask))
                factor = [1] + [int(i % 3 == 1) - int(i % 5 == 0) for i in range(1, end + 1)]
                factor[a] = -3
                for c in range(-2, 5):
                    def norm(position):
                        return [sum(weight * read(powers[4 - j], i - position * j)
                                    for j, weight in enumerate((1, 1, 1, c, 1))) for i in range(end + 1)]

                    front = product(norm(t), factor)
                    back = product(norm(s), factor)
                    q = quotient(front, mask)
                    second = quotient(q, mask)
                    third = quotient(second, mask)
                    j = t - h
                    k = t - 2 * h

                    def w(i):
                        return read(q, t + i) - read(second, i)

                    def v(i):
                        return read(second, i) - read(third, i - t)

                    test0 = front[3 * t] - q[2 * t] + 1 - c + w(j) + read(second, k)
                    test1 = front[end] - q[2 * t + a] - 2 + 2 * c + w(j + a) + v(k + a) + c * read(third, a - 3 * h)
                    assert third[0] == 1 and third[a] == -2 and (test0, test1) == (back[3 * t], back[end])
                    groups["3h=a" if 3 * h == a else "3h>a" if 3 * h > a else "3h<a"] += 1
                    if (a, t, h, c) == (3, 7, 1, 3):
                        sample = dict(a=a, t=t, h=h, C=c, reverse_cubic=c * third[0],
                                      mixed=-read(third, a - 2*h), reflected_rows=[test0, test1])
    return dict(signed_words=dict(groups), contact_example=sample)


def column_differences():
    count = 0
    for a in range(1, 5):
        for j in range(8):
            size = max(a, j*a) + 1
            for pattern in range(4):
                mask = [int(i in (0, a) or (i > a and (i * 3 + pattern) % 7 < 2)) for i in range(size)]
                row = [1] + [(3 * i + pattern) % 5 - 2 for i in range(1, size)]
                values = []
                for _ in range(j + 5):
                    values.append(row[j*a])
                    row = quotient(row, mask)
                for _ in range(j):
                    values = [y-x for x, y in zip(values, values[1:])]
                assert all(v == (-1)**j for v in values)
                count += 1
    return count


def next_band():
    # All partial coefficients are affine in u. The two evaluated coordinates are at u=0 and u=1.
    hist = Counter()
    examples = {}
    for a in (2, 3):
        for t in range(3*a, 4*a):
            end = t + a
            unknown = [j for j in range(3*a, 4*a) if j != t]
            for p in [None, *range(2*a, 3*a)]:
                for n_extra in range(min(2, len(unknown)) + 1):
                    for extra in combinations(unknown, n_extra):
                        units = sorted({0, a, *extra} | ({p} if p is not None else set()))
                        mask = [int(i in units) for i in range(end + 1)]
                        b0, b1 = [1], [1]
                        def draw(i):
                            if i == end + 1:
                                if p is not None and b0[p - 2*a] != 1:
                                    return
                                u0 = quotient(b0, mask)
                                u1 = quotient(b1, mask)
                                e = read(b0, t - 2*a) - read(b0, t - 3*a)
                                diff = 0
                                if p is not None:
                                    cross = read(b0, t - a - p)
                                    e += 2*cross
                                    diff = read(b0, t + a - 2*p) - cross
                                    assert read(b0, t - 2*a) + cross <= 1
                                assert (u0[t], u1[t]) == (1+e, e)
                                assert (u0[end], u1[end]) == (-1-e+diff, 1-e+diff)
                                hist[str(e)] += 1
                                label = "E="+str(e)
                                if label not in examples:
                                    examples[label] = dict(a=a,t=t,units=units,p=p,
                                        early_B_units=[j for j in range(t) if b0[j]],delta=diff)
                                if len(extra)==2 and "two_later_units" not in examples:
                                    examples["two_later_units"] = dict(a=a,t=t,units=units,
                                        early_B_units=[j for j in range(t) if b0[j]])
                                return
                            left = sum(read(b0, i-j) for j in units if j)
                            right = sum(read(b1, i-j) for j in units if j) + read(b1, i-t)
                            for f in (0,1):
                                x, y = f-left, f-right
                                if (x not in (0,1) or y not in (0,1) or
                                    (i==t and (x,y)!=(1,0)) or (i==end and (x,y)!=(0,1))):
                                    continue
                                b0.append(x)
                                b1.append(y)
                                draw(i+1)
                                b0.pop()
                                b1.pop()
                        draw(1)
    return dict(prefixes=sum(hist.values()), E_histogram=dict(sorted(hist.items())), examples=examples)


def supplied(stem):
    target = ROOT/"review"/stem
    computed = json.loads(subprocess.check_output([sys.executable, "-X", "utf8", "-S", "-B", str(target.with_suffix(".py"))]))
    assert computed == json.loads(target.with_suffix(".json").read_bytes())
    return computed


def measure():
    return dict(signed_endpoint_rows=endpoints(), arbitrary_columns=column_differences(),
                next_band_affine_prefixes=next_band(),
                supplied_prefix=supplied("Green28-R24-quartic-prefix-control"),
                supplied_ninth=supplied("Green28-R24-ninth-controls"))


if __name__ == "__main__":
    print(json.dumps(measure(), ensure_ascii=False, sort_keys=True, indent=2))
