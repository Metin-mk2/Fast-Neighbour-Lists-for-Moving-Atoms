# Invalid inputs -> ArgumentError instead of a silently wrong pair list.
# Valid edge cases must still pass.
@testset "input checks" begin
    pos = [0.0 1.0; 0.0 0.0; 0.0 0.0]   # two atoms, distance 1

    @testset "valid inputs are accepted" begin
        @test NeighbourSearch.check_search_inputs(pos, 10.0, 1.0) === nothing
        # just below L/2 = 5: still allowed
        @test candidate_pairs(pos, 10.0, 4.999) == [(1, 2)]
        # integers are valid Real inputs
        @test candidate_pairs([0 1; 0 0; 0 0], 10, 2) == [(1, 2)]
        # 0 or 1 atom: valid, no pairs
        @test isempty(candidate_pairs(zeros(3, 0), 10.0, 1.0))
        @test isempty(candidate_pairs(zeros(3, 1), 10.0, 1.0))
    end

    @testset "positions must be 3 × N" begin
        # 2 rows: otherwise BoundsError at positions[3, j]
        @test_throws ArgumentError candidate_pairs(zeros(2, 4), 10.0, 1.0)
        # 4 rows: otherwise 4th row silently ignored
        @test_throws ArgumentError candidate_pairs(zeros(4, 3), 10.0, 1.0)
        # atoms as rows (N × 3, N = 5): otherwise wrong pairs, no error
        # (transposed 3 × 3 not detectable)
        @test_throws ArgumentError candidate_pairs(zeros(5, 3), 10.0, 1.0)
    end

    @testset "box_length must be positive and finite" begin
        # 0: division by zero in minimum_image
        @test_throws ArgumentError candidate_pairs(pos, 0.0, 1.0)
        # negative: no physical meaning
        @test_throws ArgumentError candidate_pairs(pos, -10.0, 1.0)
        # Inf: minimum_image gives Inf * 0 = NaN
        @test_throws ArgumentError candidate_pairs(pos, Inf, 1.0)
        # NaN: fails every comparison
        @test_throws ArgumentError candidate_pairs(pos, NaN, 1.0)
    end

    @testset "cutoff must satisfy 0 < cutoff < box_length / 2" begin
        # <= 0: no pair can ever be found
        @test_throws ArgumentError candidate_pairs(pos, 10.0, 0.0)
        @test_throws ArgumentError candidate_pairs(pos, 10.0, -1.0)
        # NaN: caught because check is !(0 < cutoff < L/2)
        @test_throws ArgumentError candidate_pairs(pos, 10.0, NaN)
        # >= L/2: several images of one atom within cutoff,
        # minimum_image only counts the nearest
        @test_throws ArgumentError candidate_pairs(pos, 10.0, 5.0)   # exactly L/2
        @test_throws ArgumentError candidate_pairs(pos, 10.0, 7.0)
    end
end
