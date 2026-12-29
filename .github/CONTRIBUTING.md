# Contributing

Thanks for contributing to Universal Timestamp.

1. Find or open a scoped [issue](https://github.com/mozrin/universal_timestamp/issues).
   Maintainers track it in the [Universal Timestamp Project](https://github.com/users/mozrin/projects/15).
2. Start from `develop`. Use a fork if needed. For the 0.x line, name your
   branch `wip/0/<issue>-<slug>`, for example `wip/0/42-parse-fractions`.
3. Follow the [style guide](STYLE_GUIDE.md). Add a regression case for a
   defect and run the affected tests. Use `make test_c` for the core and
   `make test_cpp`, `make test_bash`, `make test_python`, `make test_go` or
   `make test_rust` for the corresponding wrapper.
4. Open a pull request against `develop`. Include the issue, behavior change,
   checks run and any platform limitations. Maintainers use merge commits.
   The owner reviews promotion to `main`.

For documentation changes, see the [wiki workflow](README.md).

by-dolly
