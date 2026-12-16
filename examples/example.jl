# AI-assisted (Claude Code, Opus 5.5), reviewed by Louis
using NeighbourSearch

box_length = 10.0
cutoff = 2.5

# One column per atom: (x, y, z)
positions = [0.5  9.5  5.0  5.0;
             5.0  5.0  5.0  5.0;
             5.0  5.0  2.0  4.5]

pairs = candidate_pairs(positions, box_length, cutoff)
println("Found pairs: ", pairs)

# Atoms 1 and 2 are 9.0 apart inside the box, but only 1.0 apart across the
# periodic boundary at x = 0 / x = 10, so they are neighbours.
# Atoms 3 and 4 are exactly 2.5 apart. The cutoff is strict (< 2.5), so they are excluded.
expected = [(1, 2)]
println("Matches expected ", expected, ": ", pairs == expected)
