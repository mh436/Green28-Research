"""Independent integer checks for the examples and boundary arguments in referee.md."""


def check_supports():
    for layer, first in (("P0", 4), ("P2", 3)):
        total_cuts = 0
        for parameter in range(first, 65):
            if layer == "P0":
                v = w = 2 * parameter - 2
                shift = 3 * parameter - 4
            else:
                v, w, shift = 2 * parameter + 2, parameter + 2, 3 * parameter + 2
            n = shift + w
            support = set(range(v + 1)) | (set(range(shift, n + 1)) - {shift + 1})
            max_equal_width = (2 * n + 1) // 5
            assert any(max_equal_width < i < n - max_equal_width for i in support)
            meets_width_two = False
            for points in (support, {n - i for i in support}):
                positive = points - {0}
                indecomposable = {e for e in positive if not any(
                    e - i in positive for i in positive if i < e)}
                assert indecomposable == {1} and 2 in points
                ordered = sorted(points)
                for low, high in zip(ordered, ordered[1:]):
                    width, gap = n - high, high - low
                    total_cuts += 1
                    assert high < max(2 * low, width)
                    assert not (2 * low <= n and width <= high and
                                3 * low <= 2 * high and 2 * low + width <= 2 * high)
                    if abs(low - width) <= gap:
                        assert min(low, width) > gap + 1
                        meets_width_two |= min(low, width) <= gap + 2
            assert meets_width_two == (layer == "P2")
        print(f"{layer}: {65-first} supports, {total_cuts} oriented cuts")


def check_width_two_prefix():
    checked = boundary = 0
    for gap in range(3, 51):
        b = gap + 2
        for p in range(gap + 1):
            cutoff = min(p + 2, b - 1)
            for i in range(3 * b + gap + 1):
                if p < i < p + gap:
                    continue
                for j in (0, 2, b):
                    if i + j == b and i > 0:
                        boundary += int(i <= p and j <= 2)
                        continue
                    assert (i + j <= cutoff) == (i <= p and j <= 2)
                    checked += 1
    print(f"Width two: {checked} pairs, {boundary} saturated boundary pairs")


def check_sparse_upper_short_proof():
    for w in range(6, 65):
        v = 2 * w - 2
        support = {0, w} | set(range(v, 2 * v + 1))
        candidates = {i for i in support if i > 0 and 2 * i in support}
        assert candidates == {w, v}
        c = v + w - 1
        assert c in support
        assert not any(c - i in support for i in support if 0 < i < c)
        assert all(c + t not in support for t in candidates)
    print("Sparse upper block: 59 reversed supports satisfy the earlier exclusion")


def check_central_rows():
    models = pairs = eligible_tight = 0
    for h in range(7):
        for p in range(h + 1):
            for q in range(h - p + 1):
                for r in range(h - p - q + 1):
                    for u in range(q, h - p - r + 1):
                        limits_a = [(0, p), (p + r, h - u), (h - u, h - q), (h, h + p)]
                        limits_b = [(0, q), (q, h - p - r), (h - p - r, h - p)]
                        a = [(s, i) for s, (lo, hi) in enumerate(limits_a) for i in range(lo, hi + 1)]
                        b = [(s, i) for s, (lo, hi) in enumerate(limits_b) for i in range(lo, hi + 1)]
                        sums = sorted({(s + t, i + j) for s, i in a for t, j in b})
                        strides = [h + 1, 2 * h + 1]
                        extreme = (q == 0 and p + r == h and u == 0) or (
                            r == 0 and p + q == h and u == h - p)
                        if h > 0 and p + q > 0 and p + r > 0 and not extreme:
                            strides.append(h)
                            eligible_tight += 1
                        for stride in strides:
                            packed = [stride * s + i for s, i in sums]
                            assert packed == sorted(set(packed))
                        pairs += len(a) * len(b)
                        models += 1
    print(f"Central rows: {models} models, {pairs} pairs, {eligible_tight} tight models")


if __name__ == "__main__":
    check_supports()
    check_sparse_upper_short_proof()
    check_width_two_prefix()
    check_central_rows()
