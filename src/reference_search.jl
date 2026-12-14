
"""Enumerate all distinct candidate pairs, including pairs outside the cutoff."""
function all_pairs(positions, box_length, cutoff)
    return ((i, j) for j in axes(positions, 2) for i in 1:(j - 1))
end

"""Return the shortest signed displacement along one periodic axis."""
minimum_image(delta, box_length) = delta - box_length * round(delta / box_length)

