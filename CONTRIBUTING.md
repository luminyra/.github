# Contributing to luminyra

Thank you for helping improve the luminyra libraries. This guide applies to every repository in the organization.

Maintainers push to `main` themselves and follow the [development standard](DEVELOPMENT.md) (in Chinese). Everyone else opens a pull request as described below.

Everyone taking part is expected to follow the [code of conduct](CODE_OF_CONDUCT.md). For questions about using a library, see [getting help](SUPPORT.md).

## Before you start

- **Bugs:** open an issue with a minimal program that reproduces the problem, the library version and the output of `go version`.
- **New features or API changes:** open an issue first and describe the use case. The libraries aim to stay small, so a discussion up front saves work on both sides.
- **Small fixes** such as typos, documentation improvements or obvious bugs can go straight to a pull request.
- **Security issues** must not be reported in public issues; follow the [security policy](SECURITY.md).

## Development setup

You need Go 1.27 or later. Each library's root module has no third-party dependencies (`trans`, a gRPC gateway, depends on gRPC and Protobuf); optional integrations live in sub-modules with their own `go.mod`:

```sh
git clone https://github.com/luminyra/<library>.git
cd <library>
go test ./...
```

Some libraries depend on others, for example `memo`, `resil`, `rx` and `srv` on `conc`, and `tick` on `conc`, `errs` and `resil`. To change them together, clone the libraries side by side and add a `go.work` in the parent directory that uses them; do not commit it. CI runs with `GOWORK=off` against the published versions.

## Checks

The [shared Go workflow](.github/workflows/go.yml) runs `make check`, including the `go fix -diff` gate, and scans every module with `govulncheck`. The job summary shows whether the Go module and build cache was restored, followed by the coverage results.

```sh
make check      # formatting, go mod tidy, go vet, shuffled race tests with the coverage gate, examples
make fix        # modernizations that go fix would apply; must be empty
make cover      # race tests and library coverage; fails below 95% (COVER_MIN)
make bench      # benchmarks, saved to bench.txt (BENCH=regexp, COUNT=runs)
make examples   # run the examples
```

Pull requests run each fuzz target in `make check` with `FUZZTIME=1s`. Race detection stays enabled, with `GORACE=atexit_sleep_ms=0` to skip the one-second wait at process exit. Pushes and local runs keep the full fuzz budget and default exit delay. Any integration suites in `make check` run in both cases.

CI scans up to two modules at a time with `govulncheck`. For four or more modules, the job downloads one snapshot of the Go vulnerability database and compares its metadata with the live index. If the download or comparison fails, each scan uses the online database.

Make targets run serially by default. Repositories with independent targets can set `check-jobs: 2` in the shared workflow call after verifying `make -j2 --output-sync=target check`.

Pushing a release tag (`v1.2.3`, or `dir/v1.2.3` for a sub-module) runs the [release check](.github/workflows/release.yml), which installs the tagged module through the public module proxy as a user would.

After verification, the [publish workflow](.github/workflows/publish.yml) creates a GitHub Release for each final version. Name each tag in the changelog on a line beginning with “Released as”, enclosing each tag in backticks. Submodule releases never replace the latest root release. Keep verification read-only and grant write access only to the separate publish job.

For a change that affects performance, run `make bench` before and after, and include the [benchstat](https://pkg.go.dev/golang.org/x/perf/cmd/benchstat) comparison in the pull request.

## Guidelines

### Code

- Keep the standard library first: do not add what `slices`, `maps`, `cmp`, `iter` or `log/slog` already provide.
- Do not add third-party dependencies to a root module. An integration with a third-party SDK goes in a sub-module with its own `go.mod` inside the library, such as `obs/telemetry` or `trans/ws`; `trans` itself depends on gRPC and Protobuf because it is a gRPC gateway. Dependencies between Luminyra libraries point down, never in a cycle: `conc`, `fp`, `coll`, `errs`, `sl`, `codec`, `conf`, `ioc` and `obs` depend on the standard library alone; `memo`, `resil`, `rx` and `srv` use `conc`; `tick` uses `conc`, `errs` and `resil`; `trans` uses `errs`. A sub-module must not import another module's `internal` packages. A new dependency between libraries needs an issue first.
- Use current Go: generic methods, iterators, `errors.AsType`, `new(expr)` and other features of the supported Go versions.
- Every exported identifier needs a doc comment in English that starts with its name. Use doc links such as `[Seq.Map]` when referring to other identifiers.

### Database migrations

See the [upgrade routes and preflight checks](MIGRATIONS.md) for older databases.

Keep the names and bytes of migrations already on main, including comments.
Add a higher version in the same directory. The shared workflow checks the
previous files on pushes and pull requests. Cask also rejects a changed
checksum or an out-of-order migration at startup.

Test both a new database and an upgrade. On a disposable schema, run the
previous migrations, insert representative rows, apply the new migrations
twice and verify the rows and constraints. For rolling updates, deploy
readers of the new format before writers. Document the oldest supported
schema, any backfill, and how to restore a backup before releasing.
Do not change a checksum to make an incompatible database start.

### Tests and examples

- Add or update tests for every behavior change. Tests live next to the code they cover: `seq.go` is tested in `seq_test.go`.
- Prefer table-driven tests and `t.Context()`. Test time-dependent code with `testing/synctest` instead of real sleeps.
- New public API needs an `Example` function in `example_test.go` with an `// Output:` comment.
- Write snippets for the documentation site as Go `Example` functions in `example_test.go` with an `// Output:` comment. The site displays the function body and its tested output. Keep standalone programs under `examples/` when readers need to run a command or service with `go run`, and follow the module dependency rules above.

### Commits and pull requests

- Write commit messages in the [Conventional Commits](https://www.conventionalcommits.org) style, for example `feat: add Seq.Zip` or `fix: keep order in Union`.
- Keep a pull request focused on one change, and do not mix refactoring with behavior changes.
- Add a line under `## [Unreleased]` in `CHANGELOG.md` for every user-visible change.
- By contributing, you agree that your contribution is licensed under the MIT License of the repository.

### Idempotency

Document what a key identifies, who can reuse it and how long it lasts.
Choose the contract per operation. A unique key on a business row may
be enough. No particular library is required.

- For a payment, till rejects a reused key with changed parameters.
  For a notification, bell returns the first notification with `duplicate`
  when a valid request reuses the key in the same app.
- Say whether a concurrent caller waits, gets a pending resource or
  receives a retry hint as with `stamp.Do`. Keep the same operation ID.
- If a provider's reply is lost, check the outcome before resubmitting
  and reuse the provider key. With `stamp.Do`, wrap `stamp.ErrUncertain`
  and reconcile on recovery. An expired lease does not prove failure.
- Specify when a completed key becomes reusable after its TTL. During
  deletion retention, murmur returns `MURMUR_NOT_FOUND` for a deleted post
  and lark returns `LARK_GROUP_DISBANDED` for a disbanded group.

Test concurrent calls, changed inputs, lost replies and both sides of expiry.
Repeat after a permission change or deletion. Check the returned IDs and
errors, persisted rows, events and provider effects across retries.
