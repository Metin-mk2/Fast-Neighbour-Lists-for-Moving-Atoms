
"""
Comment refined with AI-Assistance.
Reference neighbour search for N atoms in a periodic cubic box of side length L.
Goal: Find all distinct pairs (i, j) with i < j whose periodic distance is strictly less than cutoff.

Input positions is a 3 x N matrix, where each column positions[:, i] holds the (x, y, z)
coordinates of atom i in [0, L), accessed as positions[coordinate, atom_id].
Example:
[
          Atom 1    Atom 2    Atom 3
  x     [  0.1       5.0       0.2  ],
  y     [  0.2       5.0       0.2  ],
  z     [  0.3       5.0       0.3  ]
]
"""


"""Enumerate all distinct candidate pairs, including pairs outside the cutoff."""
function all_pairs(positions, box_length, cutoff)
    return ((i, j) for j in axes(positions, 2) for i in 1:(j - 1))
end

"""Return the shortest signed displacement along one periodic axis."""
minimum_image(delta, box_length) = delta - box_length * round(delta / box_length)

"""Return a subset of all_pairs with only points which have a periodic distance less than cutoff"""
function candidate_pairs(positions::AbstractMatrix{<:Real}, box_length::Real, cutoff::Real)::Vector{Tuple{Int, Int}}
    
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