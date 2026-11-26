# Contributing to luminyra

Thank you for helping improve the luminyra libraries. This guide applies to every repository in the organization.

Everyone taking part is expected to follow the [code of conduct](CODE_OF_CONDUCT.md). For questions about using a library, see [getting help](SUPPORT.md).

## Before you start

- **Bugs:** open an issue with a minimal program that reproduces the problem, the library version and the output of `go version`.
- **New features or API changes:** open an issue first and describe the use case. The libraries aim to stay small, so a discussion up front saves work on both sides.
- **Small fixes** such as typos, documentation improvements or obvious bugs can go straight to a pull request.
- **Security issues** must not be reported in public issues; follow the [security policy](SECURITY.md).

## Development setup

You need Go 1.27 or later. Each library is a single module with no third-party dependencies:

```sh
git clone https://github.com/luminyra/<library>.git
cd <library>
go test ./...
```

`memo`, `resil` and `rx` depend on `conc`. To change them together, clone the libraries side by side and add a `go.work` in the parent directory that uses them; do not commit it. CI runs with `GOWORK=off` against the published versions.

## Checks

Pull requests must pass the same checks as CI. Every repository has a Makefile; run `make` to list the targets:

```sh
make check      # formatting, go mod tidy, go vet, race tests and the coverage gate
make fix        # modernizations that go fix would apply; should be empty
make cover      # coverage of the library package; fails below 95% (COVER_MIN)
make bench      # benchmarks, saved to bench.txt (BENCH=regexp, COUNT=runs)
make examples   # run every program in examples/
```

For a change that affects performance, run `make bench` before and after, and include the [benchstat](https://pkg.go.dev/golang.org/x/perf/cmd/benchstat) comparison in the pull request.

## Guidelines

### Code

- Keep the standard library first: do not add what `slices`, `maps`, `cmp`, `iter` or `log/slog` already provide.
- Do not add third-party dependencies. The only dependencies between Luminyra libraries point down to `conc`, the concurrency base layer, and only from `memo`, `rx`, `ioc` and `resil`, when a feature needs one of its primitives. `conc`, `fp`, `coll`, `errs` and `sl` depend on the standard library alone. A new dependency between libraries needs an issue first.
- Use current Go: generic methods, iterators, `errors.AsType`, `new(expr)` and other features of the supported Go versions.
- Every exported identifier needs a doc comment in English that starts with its name. Use doc links such as `[Seq.Map]` when referring to other identifiers.

### Tests and examples

- Add or update tests for every behavior change. Tests live next to the code they cover: `seq.go` is tested in `seq_test.go`.
- Prefer table-driven tests and `t.Context()`. Test time-dependent code with `testing/synctest` instead of real sleeps.
- New public API needs an `Example` function in `example_test.go` with an `// Output:` comment.
- Programs under `examples/` must stay runnable with `go run`, use only the library itself and the standard library, and keep their `// region:` markers, because the documentation site extracts code from them.

### Commits and pull requests

- Write commit messages in the [Conventional Commits](https://www.conventionalcommits.org) style, for example `feat: add Seq.Zip` or `fix: keep order in Union`.
- Keep a pull request focused on one change, and do not mix refactoring with behavior changes.
- Add a line under `## [Unreleased]` in `CHANGELOG.md` for every user-visible change.
- By contributing, you agree that your contribution is licensed under the MIT License of the repository.
