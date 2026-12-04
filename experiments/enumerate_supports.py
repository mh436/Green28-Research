"""Generate exact certificates for normalized, ordered, positive-degree supports."""

import argparse
from collections import Counter, defaultdict
from itertools import product
import json
from pathlib import Path


RESULTS = Path(__file__).resolve().parents[1] / "results"


def supports(degree):
    """Nonzero constant and leading terms; bits are ordinary exponents."""
    for interior in range(1 << (degree - 1)):
        mask = 1 | (interior << 1) | (1 << degree)
        yield mask, tuple(i for i in range(degree + 1) if mask & (1 << i))


def classify(left, right):
    fibers = defaultdict(list)
    for i, j in product(left, right):
        fibers[i + j].append((i, j))

    single_left, single_right = {}, {}
    collisions = []
    for fiber in fibers.values():
        if len(fiber) == 1:
            i, j = fiber[0]
            single_left[i] = j
            single_right[j] = i
        else:
            collisions.append(fiber)

    if not collisions:
        return {"kind": "direct"}
    for fiber in collisions:
        for i, j in fiber:
            if i in single_left and j in single_right:
                other = next(edge for edge in fiber if edge != (i, j))
                return {"kind": "clash", "pair": (i, j), "other": other,
                        "anchors": (single_left[i], single_right[j])}
    return {"kind": "unresolved"}


def run(limit, output):
    output.mkdir(parents=True, exist_ok=True)
    info = {"max_product_degree": limit, "by_degree": [], "totals": {}}
    total = Counter()
    with (output / "support-certificates.jsonl").open("w", encoding="utf8", newline="\n") as log:
        for n in range(limit + 1):
            stats = Counter()
            for m in range(1, n):
                for (a, left), (b, right) in product(supports(m), supports(n - m)):
                    record = classify(left, right)
                    stats[record["kind"]] += 1
                    row = {"a": a, "b": b, **record}
                    log.write(json.dumps(row, separators=(",", ":")) + "\n")
            info["by_degree"].append({
                "degree": n, "normalized_products": 1 if n == 0 else 1 << (n - 1),
                "ordered_pairs": sum(stats.values()), "direct": stats["direct"],
                "clash": stats["clash"], "unresolved": stats["unresolved"],
            })
            total.update(stats)
    info["totals"] = {
        "normalized_products": sum(row["normalized_products"] for row in info["by_degree"]),
        "ordered_pairs": sum(total.values()), "direct": total["direct"],
        "clash": total["clash"], "unresolved": total["unresolved"],
    }
    (output / "support-summary.json").write_text(
        json.dumps(info, indent=2) + "\n", encoding="utf8", newline="\n")
    print(json.dumps(info["totals"], sort_keys=True))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--max-degree", type=int, default=10)
    parser.add_argument("--out", type=Path, default=RESULTS)
    options = parser.parse_args()
    if options.max_degree < 0:
        parser.error("degree must be nonnegative")
    run(options.max_degree, options.out)
