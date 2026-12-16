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

| Date       | Commit    | Author | File / area                                        | Tool / model           | Kind of help                                         | Reviewed by |
| ---------- | --------- | ------ | -------------------------------------------------- | ---------------------- | ---------------------------------------------------- | ----------- |
| 2026-12-15 | `5455eb2` | Metin  | `src/reference_search.jl` (header comment)         | Antigravity (Gemini 4 Neon)              | Refined the explanatory comment                      | Metin   |
| 2026-12-15 | `cd10565` | Marlon | `.gitignore`, `Project.toml`, `LLM_USAGE.md`       | Claude Code (Opus 5.5) | Repository cleanup, template for this file           | Marlon      |
| 2026-12-15 | `35f8622` | Marlon | `src/input_checks.jl`, `test/test_input_checks.jl` | Claude Code (Opus 5.5) | Input validation explanation for `candidate_pairs` and its tests | Marlon      |
| 2026-12-15 | `086f29f` | Leo    | `src/reference_search.jl`, `test/runtests.jl`      | OpenAI Codex           | Generated explanatory comments                       | Leo  |
| 2026-12-16 | _fill in_ | Louis  | `examples/example.jl`, `README.md`                 | Claude Code (Opus 5.5) | Example script and Getting Started section           | Marlon       |

Add a row for every further AI-assisted contribution. Leave _fill in_ until the author confirms the tool and version used.

## External packages and adapted code

| Package / source                                   | Purpose                                    | Used in                   |
| -------------------------------------------------- | ------------------------------------------ | ------------------------- |
| Starter code: `reference_search.jl`                | `all_pairs`, `minimum_image`               | `src/reference_search.jl` |
| Starter code: `lj_md.jl`, `lj_liquid.toml`, viewer | Lennard-Jones simulator, trajectory viewer | `example/` (to be added)  |
| Test (Julia standard library)                      | Automated tests                            | `test/`                   |
