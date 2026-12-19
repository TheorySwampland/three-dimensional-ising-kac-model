"""Integer witness for the four-copy comparison in output/pool-bound.md."""

from collections import defaultdict, deque
from fractions import Fraction
from itertools import product
from math import prod

# Bits 0,1,2 are visible. Bit 3 is the source.
EDGES = ((0, 1), (0, 2), (1, 2), (0, 3), (1, 3), (2, 3))
X = ((1, 1), (1, 1), (1, 1), (8, 3), (7, 3), (3, 2))
Y = ((5, 1), (5, 1), (12, 1), (13, 10), (7, 5), (7, 5))


def sign(t, i):
    return 2 * ((t >> i) & 1) - 1


def weight(t, model):
    return prod(pair[sign(t, i) != sign(t, j)]
                for (i, j), pair in zip(EDGES, model, strict=True))


def local(model):
    table = []
    for t in range(8):
        minus, plus = weight(t, model), weight(t + 8, model)
        table.append((plus + minus, plus - minus))
    return table


def pooled(state):
    return tuple(sum(((state[j] >> i) & 1) * (1 if j < 2 else -1)
                     for j in range(4)) for i in range(3))


def potential(d):
    # Rows are indexed by d[1], columns by d[0], blocks by d[2].
    x, y, z = d
    if z > 0:
        return -potential((-x, -y, -z))
    return (
        ((0, 1, 2, 3, 4), (1, 2, 3, 4, 3), (2, 1, 2, 3, 2),
         (1, 0, 1, 2, 1), (0, -1, 0, 1, 2)),
        ((1, 2, 3, 4, 3), (2, 1, 2, 3, 2), (1, 0, 1, 2, 1),
         (0, -1, 0, 1, 0), (-1, -2, -1, 0, 1)),
        ((0, 1, 2, 3, 2), (1, 0, 1, 2, 1), (0, -1, 0, 1, 0),
         (-1, -2, -1, 0, -1), (-2, -3, -2, -1, 0))
    )[z + 2][y + 2][x + 2]


def labelled(s):
    if ((s[2:] == (0, 0) and sorted(s[:2]) == [3, 5]) or
            (s[2:] == (7, 7) and sorted(s[:2]) == [2, 4])):
        return 0
    return potential(pooled(s))


def check_moves(s):
    for i in range(3):
        for j in range(4):
            t = list(s)
            t[j] ^= 1 << i
            assert abs(labelled(s) - labelled(tuple(t))) <= 1
        for j, k in product((0, 1), (2, 3)):
            if sign(s[j], i) < 0 and sign(s[k], i) < 0:
                t = list(s)
                t[j] |= 1 << i
                t[k] |= 1 << i
                assert labelled(tuple(t)) <= labelled(s)

def certify_transport(load):
    """Ship negative load to positive load on unit ascents only."""
    assert sum(load.values()) == 0 and len(load) == 125
    need = sum(max(v, 0) for v in load.values())
    cap = defaultdict(lambda: defaultdict(int))
    start, end = "source", "sink"

    def edge(x, y, n):
        cap[x][y] += n
        cap[y][x] += 0

    for d, value in load.items():
        if value > 0:
            edge(d, end, value)
        if value < 0:
            edge(start, d, -value)
        for j, step in product(range(3), (-1, 1)):
            e = list(d)
            e[j] += step
            e = tuple(e)
            if e in load:
                gain = potential(e) - potential(d)
                assert abs(gain) <= 1
                if gain == 1:
                    edge(d, e, need)

    while need:
        parent = {start: None}
        queue = deque([start])
        while queue and end not in parent:
            x = queue.popleft()
            for y, n in cap[x].items():
                if n > 0 and y not in parent:
                    parent[y] = x
                    queue.append(y)
        assert end in parent
        path = []
        y = end
        while y != start:
            path.append((parent[y], y))
            y = parent[y]
        amount = min(cap[x][y] for x, y in path)
        for x, y in path:
            cap[x][y] -= amount
            cap[y][x] += amount
        need -= amount


def main():
    a, b = local(X), local(Y)
    load = defaultdict(int)
    mass = value = 0
    for s in product(range(8), repeat=4):
        check_moves(s)
        terms = [m[t] for m, t in zip((a, a, b, b), s, strict=True)]
        p = prod(x for x, _ in terms)
        h = sum((p // x) * y for x, y in terms)
        mass += p
        value += h * labelled(s)
        load[pooled(s)] += h
    certify_transport(load)
    bound = sum(v * potential(d) for d, v in load.items())
    assert value > bound
    print("pooled optimum", Fraction(bound, mass))
    print("labelled witness", Fraction(value, mass))
    print("difference", Fraction(value - bound, mass))


if __name__ == "__main__":
    main()
