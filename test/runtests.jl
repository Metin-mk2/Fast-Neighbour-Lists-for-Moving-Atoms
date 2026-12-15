# Contents of test/runtests.jl
using NeighbourSearch
using Test

@testset "NeighbourSearch.jl" begin
    @testset "minimum_image" begin
        @test minimum_image(0.0, 10.0) == 0.0
        @test minimum_image(2.5, 10) == 2.5
        @test minimum_image(-2.5, 10.0) == -2.5

        # At half a box the sign is preserved. Just beyond it the image changes.
        @test minimum_image(5.0, 10.0) == 5.0
        @test minimum_image(-5.0, 10.0) == -5.0
        @test minimum_image(5.25, 10.0) == -4.75
        @test minimum_image(-5.25, 10.0) == 4.75

        # Crossing the periodic boundary in either direction.
        @test minimum_image(9.75, 10.0) == -0.25
        @test minimum_image(-9.75, 10.0) == 0.25
        @test minimum_image(10.0, 10.0) == 0.0
        @test minimum_image(-10.0, 10.0) == 0.0

        # At 1.5 box lengths, rounding to even selects the image two boxes away.
        @test minimum_image(12.0, 8.0) == -4.0
        @test minimum_image(-12.0, 8.0) == 4.0
    end

    # Hand-checked pairs in a periodic box of side 10.
    @testset "candidate_pairs" begin
        # distance exactly at the cutoff: must be excluded (strict <)
        pos = [0.0 1.0; 0.0 0.0; 0.0 0.0]
        @test candidate_pairs(pos, 10.0, 1.0) == []
        @test candidate_pairs(pos, 10.0, 1.5) == [(1, 2)]

        # across the periodic boundary: distance 0.2, not 9.8
        pos = [0.1 9.9; 0.0 0.0; 0.0 0.0]
        @test candidate_pairs(pos, 10.0, 0.5) == [(1, 2)]

        # three atoms on a line: distances 1, 1 and 2
        pos = [0.0 1.0 2.0; 0.0 0.0 0.0; 0.0 0.0 0.0]
        @test candidate_pairs(pos, 10.0, 1.5) == [(1, 2), (2, 3)]

        # example from the docstring: only atoms 1 and 3 are close
        pos = [0.1 5.0 0.2; 0.2 5.0 0.2; 0.3 5.0 0.3]
        @test candidate_pairs(pos, 10.0, 1.0) == [(1, 3)]
    end

    include("test_input_checks.jl")
end
