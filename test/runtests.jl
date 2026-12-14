# Contents of test/runtests.jl
using NeighbourSearch
using Test

@testset "NeighbourSearch.jl" begin
    @testset "minimum_image" begin
      @test minimum_image(2.5,10) == 2.5
    end
end