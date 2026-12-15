"""
    all_pairs(positions, box_length, cutoff)

Return a lazy iterator over all pairs of distinct columns of the `3 × N`
position matrix. Each pair `(i, j)` appears once, with `1 ≤ i < j ≤ N`.

`box_length` and `cutoff` are accepted for compatibility with the search
interface. Use [`candidate_pairs`](@ref) to filter by periodic distance.
"""
function all_pairs(positions, box_length, cutoff)
    return ((i, j) for j in axes(positions, 2) for i in 1:(j - 1))
end

"""
    minimum_image(delta, box_length)

Return the shortest signed displacement equivalent to `delta` along one
periodic axis of positive length `L = box_length`. The result lies in
`[-L/2, L/2]`.
For example, `minimum_image(-9.75, 10.0)` returns `0.25`.

When two images are equally close, Julia's `round` chooses the nearest even
integer for `delta / L`. In particular, both `L/2` and `-L/2` keep their sign.
"""
minimum_image(delta, box_length) = delta - box_length * round(delta / box_length)

"""
    candidate_pairs(positions, box_length, cutoff) -> Vector{Tuple{Int, Int}}

Return each atom pair `(i, j)` with `i < j` whose periodic distance is strictly
less than `cutoff`. Pairs exactly at the cutoff are excluded.

Each column of the `3 × N` matrix `positions` holds one atom's `(x, y, z)`
coordinates in `[0, box_length)`. The box is cubic. Distances are computed
by applying [`minimum_image`](@ref) along each axis and taking the Euclidean
length of the resulting displacement.

Throws an `ArgumentError` unless `positions` has 3 rows, `box_length` is
positive and `0 < cutoff < box_length / 2`; see [`check_search_inputs`](@ref).

# Examples
```jldoctest
julia> positions = [0.1 5.0 0.2; 0.2 5.0 0.2; 0.3 5.0 0.3];

julia> candidate_pairs(positions, 10.0, 1.0) == [(1, 3)]
true
```
"""
function candidate_pairs(positions::AbstractMatrix{<:Real}, box_length::Real, cutoff::Real)::Vector{Tuple{Int, Int}}
    check_search_inputs(positions, box_length, cutoff)

    pairs = Tuple{Int, Int}[]
    
    candidates = all_pairs(positions, box_length, cutoff)
    for (i, j) in candidates
        #calculate the distance for each axis
        dx = minimum_image(positions[1, j] - positions[1, i], box_length)
        dy = minimum_image(positions[2, j] - positions[2, i], box_length)
        dz = minimum_image(positions[3, j] - positions[3, i], box_length)
        
        #calculate periodic distance
        pd = sqrt(dx^2 + dy^2 + dz^2)
        
        #add pairs to the list if the distance is less than cutoff
        if pd < cutoff
            push!(pairs, (i, j))
        end
    end

    return pairs
end