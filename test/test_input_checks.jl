# Invalid inputs must be rejected with an ArgumentError instead of
# silently returning a wrong pair list.
@testset "input checks" begin
    pos = [0.0 1.0; 0.0 0.0; 0.0 0.0]   # two atoms, distance 1

    @testset "valid inputs are accepted" begin
        @test NeighbourSearch.check_search_inputs(pos, 10.0, 1.0) === nothing
        # just below half a box length
        @test candidate_pairs(pos, 10.0, 4.999) == [(1, 2)]
        # integer inputs
        @test candidate_pairs([0 1; 0 0; 0 0], 10, 2) == [(1, 2)]
        # zero or one atom: valid input, no pairs
        @test isempty(candidate_pairs(zeros(3, 0), 10.0, 1.0))
        @test isempty(candidate_pairs(zeros(3, 1), 10.0, 1.0))
    end

    @testset "positions must be 3 × N" begin
        @test_throws ArgumentError candidate_pairs(zeros(2, 4), 10.0, 1.0)
        @test_throws ArgumentError candidate_pairs(zeros(4, 3), 10.0, 1.0)
        # N × 3 layout (atoms as rows) for N ≠ 3
        @test_throws ArgumentError candidate_pairs(zeros(5, 3), 10.0, 1.0)
    end

    @testset "box_length must be positive and finite" begin
        @test_throws ArgumentError candidate_pairs(pos, 0.0, 1.0)
        @test_throws ArgumentError candidate_pairs(pos, -10.0, 1.0)
        @test_throws ArgumentError candidate_pairs(pos, Inf, 1.0)
        @test_throws ArgumentError candidate_pairs(pos, NaN, 1.0)
    end

    @testset "cutoff must satisfy 0 < cutoff < box_length / 2" begin
        @test_throws ArgumentError candidate_pairs(pos, 10.0, 0.0)
        @test_throws ArgumentError candidate_pairs(pos, 10.0, -1.0)
        @test_throws ArgumentError candidate_pairs(pos, 10.0, NaN)
        @test_throws ArgumentError candidate_pairs(pos, 10.0, 5.0)   # exactly L/2
        @test_throws ArgumentError candidate_pairs(pos, 10.0, 7.0)
    end
end
