"""Offline exact checks of the exponents and symbolic identities in PROOF.md.

The finite checks use free integer coefficient vectors for the entries of
an arbitrary local roof. They do not certify the analytic or geometric lemmas.
"""

from collections import Counter
from fractions import Fraction as Q


def check(ok, name):
    if not ok:
        raise ArithmeticError(name)


def check_exponents():
    # Each number is an exponent of the cell length, except the last one.
    a, b = Q(1, 2), Q(65, 128)
    delta = 12
    early = Q(1, 4)
    size = delta * a
    lip = delta * (a - 1)
    radius = 3 + 1 + 3 * early
    mean = min(delta - radius, size + 1)
    prefix = min(early + size, mean)
    cell = size + 1
    concentration = 2 * prefix - (2 * cell - 1)
    interpolation = prefix * (1 - b) + lip * b
    check(2**delta == 4096, "mollifier scale ratio")
    check((size, lip, radius) == (6, -6, Q(19, 4)), "mollification and radius")
    check(mean == 7 and prefix == Q(25, 4), "conditional means")
    check(concentration == Q(-1, 2), "prefix concentration")
    check(cell > prefix and 13 + lip > prefix, "net and final cell")
    check(interpolation == Q(15, 512) > 0, "primitive regularity gain")
    check(a < b < 1, "regularity order")
    tail = 1025 * (1 + a) - 1023 * (1 + b)
    check(tail == Q(-639, 128) < 0, "extension summability")


def check_interactions(radius):
    # Every coordinate of a Counter is one independent roof table entry.
    # Word bits from -radius through radius run from low to high bits.
    width = 2 * radius + 1
    full = (1 << width) - 1
    intervals = [(i, j) for i in range(-radius, radius + 1)
                 for j in range(i, radius + 1)]

    for word in range(full + 1):
        def index(i, j, shift):
            if i > j:
                return 0
            check(-radius <= i + shift and j + shift <= radius,
                  "translated support")
            block = (word >> (radius + i + shift)) & ((1 << (j - i + 1)) - 1)
            return block << (radius + i)

        def add_difference(out, i, j, shift, sign):
            for left, right, factor in ((i, j, 1), (i + 1, j, -1),
                                        (i, j - 1, -1), (i + 1, j - 1, 1)):
                out[index(left, right, shift)] += sign * factor

        original = Counter({0: 1})
        centered = Counter({0: 1})
        transfer = Counter()
        shifted_transfer = Counter()
        for i, j in intervals:
            add_difference(original, i, j, 0, 1)
            offset = -((i + j) // 2)
            check(i + offset == -((j - i) // 2), "block left endpoint")
            check(j + offset == (j - i + 1) // 2, "block right endpoint")
            add_difference(centered, i, j, offset, 1)
            for k in range(min(0, offset), max(0, offset)):
                sign = 1 if offset > 0 else -1
                add_difference(transfer, i, j, k, sign)
                add_difference(shifted_transfer, i, j, k + 1, sign)
        original[word] -= 1
        check(not any(original.values()), "interval telescoping")
        centered.update(transfer)
        centered.subtract(shifted_transfer)
        centered[word] -= 1
        check(not any(centered.values()), "centered coboundary identity")
    return full + 1


def check_clock():
    # Exact rational phase relation for a nonconstant roof and transfer.
    p = 7
    heights = [8, 7, 6, 9, 9, 7, 8, 6]
    u = [Q((i * i + 5) % 13, 83) for i in range(8)]
    for word, height in enumerate(heights):
        for digit in (0, 1):
            nxt = (2 * word + digit) % 8
            roof = Q(height, p) + u[word] - u[nxt]
            check(roof > 0, "positive roof")
            check(p * (roof - u[word] + u[nxt]) == height, "clock at seams")


if __name__ == "__main__":
    check_exponents()
    cases = sum(check_interactions(r) for r in range(5))
    check_clock()
    print("Exact exponents and rational clock verified.")
    print("Symbolic coefficient checks passed on", cases, "binary words.")
