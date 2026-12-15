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
end