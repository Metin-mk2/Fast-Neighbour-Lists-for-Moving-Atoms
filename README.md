# Fast Neighbour Lists for Moving Atoms

`NeighbourSearch` is a Julia package that finds all pairs of atoms closer than a
cutoff distance in a cubic box with periodic boundary conditions. Positions are
given as a `3 × N` matrix with one column per atom. Distances use the minimum
image convention.

## Getting Started

1. Install Julia (version 1.11 or newer), for example with
   [juliaup](https://github.com/JuliaLang/juliaup).
2. Clone the repository:

   ```sh
   git clone https://github.com/Metin-mk2/Fast-Neighbour-Lists-for-Moving-Atoms.git
   cd Fast-Neighbour-Lists-for-Moving-Atoms
   ```

3. Install the dependencies:

   ```sh
   julia --project=. -e 'using Pkg; Pkg.instantiate()'
   ```

4. Run the example:

   ```sh
   julia --project=. examples/example.jl
   ```

5. Run the tests:

   ```sh
   julia --project=. -e 'using Pkg; Pkg.test()'
   ```

## Use of AI tools

AI-assisted contributions and external packages are documented in
[LLM_USAGE.md](LLM_USAGE.md).
