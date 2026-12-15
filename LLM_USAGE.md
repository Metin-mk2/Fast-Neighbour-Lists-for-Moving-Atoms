# Use of AI Tools and External Packages

The project description (Section 7) requires us to acknowledge external packages and
significant AI-assisted contributions. Every team member is responsible for the code
they submit and must be able to explain it, whether it was written by hand, generated
by an AI tool, or adapted from an existing package.

## Team rules

1. Whoever adopts AI-generated code or text adds an entry to the table below.
2. Mark the location in the code with a short comment, e.g.
   `# AI-assisted (<tool>), reviewed by <name>`.
3. Every AI-assisted contribution is read, understood and tested by at least one
   team member before it is merged into `main`.
4. Neighbour-search packages (CellListMap.jl, NearestNeighbors.jl, Molly.jl) are used
   only outside `src/`, for validation and benchmarks.

## AI-assisted contributions

| Date       | File / area                                  | Tool / model | Kind of help                                 | Reviewed by |
|------------|----------------------------------------------|--------------|----------------------------------------------|-------------|
| 2026-12    | `src/reference_search.jl` (header comment)   | _fill in_    | Refined the comment                          | Metin       |
| 2026-12    | `test/runtests.jl` (branch `arian/tests`)    | _fill in_    | Hand-checked test cases for `candidate_pairs` | Arian       |
| 2026-12-15 | `.gitignore`, `Project.toml`, `LLM_USAGE.md` | _fill in_    | Repository cleanup, template for this file   | Marlon      |

## External packages and adapted code

| Package / source                                         | Purpose                                         | Used in            |
|----------------------------------------------------------|-------------------------------------------------|--------------------|
| Starter code (`reference_search.jl`, `lj_md.jl`, viewer) | `all_pairs`, `minimum_image`, simulator         | `src/`, `example/` |
| Test (Julia standard library)                            | Automated tests                                 | `test/`            |
