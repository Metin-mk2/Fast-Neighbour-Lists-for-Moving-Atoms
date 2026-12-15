"""
    check_search_inputs(positions, box_length, cutoff)

Throw an `ArgumentError` if the inputs of a neighbour search are invalid.
Return `nothing` otherwise.

The checks are:

- `positions` must have 3 rows, one per coordinate, and one column per atom.
- `box_length` must be positive and finite.
- `cutoff` must satisfy `0 < cutoff < box_length / 2`.

The last condition makes the minimum image convention exact. Two periodic
images of the same atom are at least `box_length` apart, so for
`cutoff < box_length / 2` at most one image of atom `j` can lie within the
cutoff of atom `i`. A larger cutoff would require counting several images per
pair, which [`minimum_image`](@ref) does not do.

A transposed `3 × 3` matrix (three atoms stored as rows) cannot be detected
from its size and is not caught here.
"""
function check_search_inputs(positions::AbstractMatrix, box_length::Real, cutoff::Real)
    if size(positions, 1) != 3
        throw(ArgumentError(
            "positions must be a 3 × N matrix with one column per atom, " *
            "got size $(size(positions))"))
    end
    if !(isfinite(box_length) && box_length > 0)
        throw(ArgumentError("box_length must be positive and finite, got $box_length"))
    end
    if !(0 < cutoff < box_length / 2)
        throw(ArgumentError(
            "cutoff must satisfy 0 < cutoff < box_length / 2 = $(box_length / 2), " *
            "got $cutoff"))
    end
    return nothing
end
