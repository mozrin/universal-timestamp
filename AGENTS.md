# Universal Timestamp

Apply the installed Codex Harness and check the root `.codexignore` first.
Use the [Universal Timestamp Project](https://github.com/users/mozrin/projects/15)
for `mozrin/universal_timestamp`. Verify the repository link and issue scope
before changes. Record the source major and use `wip/0/<issue>-<slug>` for
the current 0.x line. Follow the [contributor guide](.github/CONTRIBUTING.md).

## Build and verify

- The public C contract is in `include/universal_timestamp.h`. Build the
  library with `make build_c`. Run `make test_c test_cpp test_bash test_python`.
  The Python target checks import only. Exercise a real round trip with a
  shared library when changing the binding.
- For Go and Rust use `make test_go test_rust` with their respective toolchains.
  For PowerShell use `wrappers/powershell/test_pwsh.ps1` with a built CLI.
  Report the actual platforms and checks run.
- Keep generated files out of commits. Changes to parsing, formatting or
  calendars need focused checks in `test/test.c` and affected wrappers.

## Integration and documentation

Use reviewed merge PRs into `develop`. The owner controls promotion to
`main`. Read the source version from `universal_timestamp.pc.in` and keep
the public headers, CLI, Python and Rust versions aligned. Classify the
complete change against the published contract and verify the numeric tag
on the exact accepted development merge. The historical tag `0.0.9` points
to source declaring `0.9.0`. Preserve it.

Check the public wiki for documentation impact. Use the separate ignored
`wiki/` checkout and its actual default branch. Review and validate links,
examples and images locally, then record the published wiki revision and
corresponding source revision on the issue.

by-dolly
