"""Replay reviewer prefixes and independently read the reflected endpoint by integer division."""
import json
from fractions import Fraction
from pathlib import Path
from shutil import copyfile
import subprocess
import sys
from tempfile import TemporaryDirectory

ROOT = Path(__file__).resolve().parents[1]


def multiply(left, right, end):
    return [sum(left[j] * right[i-j] for j in range(i+1)) for i in range(end+1)]


def norm_prefix(mask, offset, coeffs, end):
    power = [1] + [0] * end
    result = [0] * (end + 1)
    for degree, elementary in enumerate(reversed(coeffs)):
        shift = (len(coeffs) - 1 - degree) * offset
        for j in range(end + 1 - shift):
            result[shift+j] += elementary * power[j]
        power = multiply(power, mask, end)
    return result


def divide_unit_prefix(numerator, denominator):
    assert denominator[0] == 1
    out = []
    for j, target in enumerate(numerator):
        out.append(target - sum(denominator[j-i] * v for i, v in enumerate(out)))
    return out


def endpoint_controls():
    t = 4
    end = 3*t
    rows = []
    for s in (5, 6, 7):
        support = {0, t+s}
        target_support = {0, 2, t, 2*t, t+s, end}
        mask = [int(j in support) for j in range(end + 1)]
        target = [int(j in target_support) for j in range(end + 1)]
        # H = P^4 + X^(2t) P^2 + X^(3t) P + X^(4t).
        elementary = [1, 0, 1, 1, 1]
        forward = norm_prefix(mask, t, elementary, end)
        backward = norm_prefix(mask, s, elementary, end)
        quotient = divide_unit_prefix(target, forward)
        assert multiply(quotient, forward, end) == target
        reflected = multiply(quotient, backward, end)
        slot = quotient[end - 2*s] if 2*s <= end else 0
        assert 1 - reflected[end] == 1 + 1 - slot
        rows.append(dict(t=t, s=s, index=end-2*s, reflected_slot=slot,
                         forward_bit=target[end], reflected_coefficient=reflected[end],
                         binary_reflected_prefix=all(z in (0, 1) for z in reflected)))
    assert [r["reflected_coefficient"] for r in rows] == [0,0,-1]
    return rows


def read_checker(name, temp):
    copyfile(ROOT/"review"/(name+".py"), temp/(name+".py"))
    subprocess.run([sys.executable, "-X", "utf8", "-S", "-B", str(temp/(name+".py"))],
                   check=True, capture_output=True)
    result = json.loads((temp/(name+".json")).read_bytes())
    expected = json.loads((ROOT/"review"/(name+".json")).read_bytes())
    if result != expected:
        raise ValueError(name+" output differs from the delivered review data")
    return result


def quartic_control():
    # Positive interior root, correct trace and second coefficient, irreducible mod 2.
    coefficients = (1, -3, 1, -1, 1)
    def value(q):
        v = Fraction(0)
        for coefficient in reversed(coefficients):
            v = v*q + coefficient
        return v
    def remainder(p, divisor):
        while p.bit_length() >= divisor.bit_length():
            p ^= divisor << (p.bit_length() - divisor.bit_length())
        return p
    mod_two = sum((coefficient % 2) << i for i, coefficient in enumerate(coefficients))
    divisors = (0b10, 0b11, 0b111)
    residues = [remainder(mod_two, divisor) for divisor in divisors]
    assert all(residues) and value(0) > 0 > value(Fraction(1, 2))
    units, t, s = (0, 2, 15, 17), 7, 10
    assert tuple(units[-1]-j for j in reversed(units)) == units
    assert 2*units[1] <= t < s < 2*t+units[1] and t+s == units[-1]
    return dict(ascending_coefficients=list(coefficients), mod_two_remainders=residues,
                values=[str(value(0)), str(value(Fraction(1, 2)))], units=list(units), t=t, s=s,
                scope="Arithmetic and unit-mask constraints only. No cofactor is asserted.")


def measure():
    if not __debug__:
        raise ValueError("The finite controls require Python assertions")
    with TemporaryDirectory() as scratch:
        where = Path(scratch)
        towers = read_checker("Green28-R22-spectrum-controls", where)
        shifts = read_checker("Green28-R22-third-prefix-controls", where)
    return dict(
        scope="Exact controls on finite prefixes. Each theorem is proved in Lean over arbitrary real factors.",
        integer_reflection=endpoint_controls(), quartic_shape_control=quartic_control(),
        two_towers=towers["tower"], inverse_cube=towers["prefix"],
        three_layer_prefixes={k:shifts[k] for k in
                             ("configurations", "accepted_with_endpoint_C", "candidate_C")},
    )


if __name__ == "__main__":
    print(json.dumps(measure(), indent=2, sort_keys=True))
