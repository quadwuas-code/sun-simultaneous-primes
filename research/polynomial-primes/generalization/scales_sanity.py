"""Finite combinatorial checks for scales.md, independent of the integral enclosure."""

from itertools import combinations, product
from math import comb, prod


def mark_check():
    # A fixed grid of synthetic labelled prime sizes, including ties.
    # Integers represent units of 1/40000, and labels are distinct.
    for v in (4604, 4524, 4404, 4004):
        w = 10000-v//2
        z, u, b = w-v, 2*w-4, 20000-2*v
        grid = list(range(((z+399)//400)*400, 40001, 400))
        grid += [z, w//2-1, w//2, v-1, w+1, b-1, b, u-1, u]
        grid = sorted(set(a for a in grid if not v <= a <= w))
        checks = 0

        def tuples(rem, pos, prefix):
            if rem in grid and rem >= grid[pos]:
                yield prefix + (rem,)
            for i in range(pos, len(grid)):
                x = grid[i]
                if 2*x > rem:
                    break
                if prefix and prefix[0] < w//2 and x < w//2:
                    continue
                yield from tuples(rem-x, i, prefix+(x,))

        for sizes in tuples(40000, 0, ()):
            g = sum(t < v for t in sizes)
            c = sum(w < t < u for t in sizes)
            s = sum(w < t < b for t in sizes)
            # Generate one member of each unordered split by requiring label zero.
            balanced = sum(u <= sizes[0] + sum(group) <= 40000-u
                           for n in range(len(sizes)-1)
                           for group in combinations(sizes[1:], n))
            m = (1-g+comb(g,2))*(1-c-balanced) - comb(g,3) + (1-g)*comb(s,2)
            assert m <= int(len(sizes) == 1), (v, sizes, m)
            checks += 1
        print(f"v={v}/40000    {checks} labelled simplex cases passed")


def prefixes():
    # Toy parameters Z=11,V=41. Labels distinguish membership in d1,d2.
    # Prime reversals, empty complements and starting with no mark are included.
    V, Z = 41, 11
    cases = {}
    for r in (1, 11, 13, 19, 29, 37):
        for marks in product((0, 1, 2), repeat=4):
            labels = [(p, side) for p, side in zip((2,3,5,7), marks) if side in (1,2)]
            seq = [p for p,side in labels]
            part2 = [p for p,side in labels if side == 2]
            if r*prod(part2) > V:
                key, selected = 'first split', part2
            elif r*prod(seq) > V:
                key, selected = 'second split', seq
            else:
                key, selected = 'short', []
            if selected:
                admissible = []
                for n in range(1, len(selected)+1):
                    for chosen in combinations(selected, n):
                        t = r*prod(chosen)
                        rem = [x for x in selected if x not in chosen]
                        if t>V and t//max(chosen)<=V and max(chosen)<min(rem,default=1000):
                            assert t <= V*Z
                            admissible.append(chosen)
                assert len(admissible) == 1
                chosen = admissible[0]
                t2 = prod(p for p in chosen if p in part2)
                e2 = prod(part2)//t2
                assert (r*t2 <= V//e2) == (key == 'second split')
            else:
                assert r*prod(seq)*37 < V**2
            cases[key] = cases.get(key, 0) + 1
    print('Labelled prefix checks passed', cases)


if __name__ == '__main__':
    mark_check()
    prefixes()
