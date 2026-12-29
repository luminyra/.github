<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://images.luminyra.dev/luminyra/brand/profile-dark.webp">
  <img alt="Luminyra portrait with warm dry-brush strokes." src="https://images.luminyra.dev/luminyra/brand/profile-light.webp" width="100%">
</picture>

<p align="center">
  <b>Go libraries, agent runtimes and services for building AI and web applications.</b>
  <br>
  <sub>Generic methods&nbsp;&nbsp;·&nbsp;&nbsp;Iterators&nbsp;&nbsp;·&nbsp;&nbsp;Standard library first&nbsp;&nbsp;·&nbsp;&nbsp;Benchmarked</sub>
</p>

<p align="center">
  <a href="https://go.dev/doc/devel/release"><img alt="Go 1.27+" src="https://img.shields.io/badge/Go-1.27%2B-c8763a?style=flat-square&logo=go&logoColor=white&labelColor=3b2a22"></a>
  <img alt="Library packages import no third-party code" src="https://img.shields.io/badge/library%20third--party%20imports-none-c8763a?style=flat-square&labelColor=3b2a22">
  <img alt="Library test coverage of at least 95%" src="https://img.shields.io/badge/library%20coverage-%E2%89%A595%25-c8763a?style=flat-square&labelColor=3b2a22">
  <img alt="MIT License" src="https://img.shields.io/badge/license-MIT-c8763a?style=flat-square&labelColor=3b2a22">
</p>

| Explore | Start here if you want to… |
| :-- | :-- |
| [Foundations](#foundations) | Add a small Go library to an existing project. |
| [Runtimes and engines](#runtimes-and-engines) | Embed an agent, search engine, proxy or ledger in your own process. |
| [AI platform](#ai-platform) | Manage agents, model traffic, sandboxes, plugins and credentials. |
| [Application platform](#application-platform) | Add identity, payments, messaging or other services to an app. |
| [Clients and console](#clients-and-console) | Connect an app or manage services from a browser. |
| [Developer tools](#developer-tools) | Find documentation, run services and deploy them. |

[Get started with Go](#get-started) · [Project gallery](#gallery)

## Foundations

Each library has its own Go module. Install only the ones you need. Optional integrations such as `obs/telemetry` and `dove/nats` keep their dependencies in separate modules.

### Language and data structures

| Library | Use it to |
| :-- | :-- |
| [**errs**](https://github.com/luminyra/errs) | Attach error codes, typed context and stack traces to errors. |
| [**coll**](https://github.com/luminyra/coll) | Filter, transform and group collections with lazy pipelines. |
| [**fp**](https://github.com/luminyra/fp) | Handle missing values and chain steps that can fail. |
| [**coin**](https://github.com/luminyra/coin) | Calculate taxes and split payments in whole minor units. |
| [**rx**](https://github.com/luminyra/rx) | Combine event streams from channels, timers or iterators. |
| [**conc**](https://github.com/luminyra/conc) | Limit concurrent work, queue jobs or share in-flight results. |
| [**codec**](https://github.com/luminyra/codec) | Read and write JSON, TOML and YAML with the standard library alone. |
| [**veto**](https://github.com/luminyra/veto) | Validate requests and configuration with reusable Go functions. |
| [**mark**](https://github.com/luminyra/mark) | Create typed IDs, readable short codes and check digits. |

### Building a service

| Library | Use it to |
| :-- | :-- |
| [**ioc**](https://github.com/luminyra/ioc) | Wire up services by type and close them in order. |
| [**srv**](https://github.com/luminyra/srv) | Start, health-check and gracefully shut down a service's components. |
| [**conf**](https://github.com/luminyra/conf) | Load configuration from defaults, files, environment variables and flags. |
| [**writ**](https://github.com/luminyra/writ) | Write typed command and query handlers whose events reach the outbox in the same transaction. |
| [**lock**](https://github.com/luminyra/lock) | Coordinate workers with renewable leases and fencing tokens. |
| [**tick**](https://github.com/luminyra/tick) | Run jobs on intervals, calendar times or cron schedules. |
| [**dial**](https://github.com/luminyra/dial) | Calculate billing cycles, recurring dates, business days and overnight windows. |
| [**glot**](https://github.com/luminyra/glot) | Translate messages and select plural forms for the reader’s language. |
| [**vane**](https://github.com/luminyra/vane) | Turn features on gradually, run A/B tests and pick versions per caller with feature flags. |

### Storage and events

| Library | Use it to |
| :-- | :-- |
| [**cask**](https://github.com/luminyra/cask) | Query typed rows and run transactions or SQL migrations on `database/sql`. |
| [**sieve**](https://github.com/luminyra/sieve) | Run the same filter in memory and SQL. |
| [**delta**](https://github.com/luminyra/delta) | Apply JSON patches to allowed paths and summarize field changes. |
| [**memo**](https://github.com/luminyra/memo) | Cache slow database or API lookups. |
| [**dove**](https://github.com/luminyra/dove) | Deliver events to consumer groups and retry failed deliveries. |
| [**hail**](https://github.com/luminyra/hail) | Send signed webhooks from a PostgreSQL queue, with retries per tenant. |
| [**silo**](https://github.com/luminyra/silo) | Store objects in S3-compatible storage and presign direct uploads. |

### Networking and APIs

| Library | Use it to |
| :-- | :-- |
| [**trans**](https://github.com/luminyra/trans) | Write HTTP handlers, serve gRPC, and expose it to browsers over HTTP/JSON, SSE and WebSocket. |
| [**stamp**](https://github.com/luminyra/stamp) | Replay duplicate requests and reject changed parameters under the same key. |
| [**disc**](https://github.com/luminyra/disc) | Discover ready service instances and track changes to their addresses. |
| [**resil**](https://github.com/luminyra/resil) | Retry, circuit-break, cap, rate-limit and time out calls to unreliable services. |

### Security and observability

| Library | Use it to |
| :-- | :-- |
| [**seal**](https://github.com/luminyra/seal) | Sign and verify JWTs and publish public keys. |
| [**badge**](https://github.com/luminyra/badge) | Check access by tenant, role and relationship and explain each decision. |
| [**mint**](https://github.com/luminyra/mint) | Select and reload TLS certificates without restarting a service. |
| [**veil**](https://github.com/luminyra/veil) | Mask sensitive data in logs and restore placeholders in model replies. |
| [**wake**](https://github.com/luminyra/wake) | Keep tamper-evident audit trails, written in the same transaction as the change. |
| [**sl**](https://github.com/luminyra/sl) | Redact, sample or route `log/slog` output, and log HTTP requests. |
| [**obs**](https://github.com/luminyra/obs) | Correlate logs with traces, and add OpenTelemetry to HTTP and gRPC calls. |

### Messaging and text

| Library | Use it to |
| :-- | :-- |
| [**ordo**](https://github.com/luminyra/ordo) | Issue time-ordered IDs and number the messages of each conversation. |
| [**beam**](https://github.com/luminyra/beam) | Send push notifications through APNs, FCM and WNS. |
| [**comb**](https://github.com/luminyra/comb) | Find, mask or replace listed words in text. |

## Runtimes and engines

Embed these components in Go or use them through a service. For example, Keel can call a model provider directly or route requests through Weir. Enable Keel’s memory package to store facts in Amber.

### Agents, models and execution

| Component | Use it to |
| :-- | :-- |
| [**keel**](https://github.com/luminyra/keel) | Run a coding agent with resumable sessions and tool approvals, as a Go library or CLI. |
| [**loom**](https://github.com/luminyra/loom) | Translate requests and streams between model APIs. |
| [**toll**](https://github.com/luminyra/toll) | Calculate the price of a request and enforce spending limits. |
| [**amber**](https://github.com/luminyra/amber) | Store facts with their sources and control who can recall them. Amber uses Lore for search. |
| [**lore**](https://github.com/luminyra/lore) | Search messages, documents and agent memories with access controls. |
| [**dock**](https://github.com/luminyra/dock) | Serve your service's actions to AI agents as MCP tools, with approval for risky calls. |
| [**isle**](https://github.com/luminyra/isle) | Create and manage sandboxes through a common Go interface and provider adapters. |
| [**crew**](https://github.com/luminyra/crew) | Send commands to remote executors and collect their results across crashes and reconnects. |
| [**tide**](https://github.com/luminyra/tide) | Run durable processes that wait for an approval, a remote execution or a deadline. |

### Traffic, connections and accounting

| Component | Use it to |
| :-- | :-- |
| [**lane**](https://github.com/luminyra/lane) | Route and balance HTTP and gRPC requests in a Go reverse proxy. |
| [**moor**](https://github.com/luminyra/moor) | Hold WebSocket and TCP connections and push messages across nodes. |
| [**book**](https://github.com/luminyra/book) | Track prepaid credit with double-entry transfers, holds and captures. |

## AI platform

Run Fleet to manage Keel agents across machines. A worker starts Keel and can send shell commands and file operations to Atoll. If you only need a shared model endpoint, start with Weir.

| Service | Use it to |
| :-- | :-- |
| [**fleet**](https://github.com/luminyra/fleet) | Start and stop agents, select workers and dispatch remote tasks through Crew. |
| [**weir**](https://github.com/luminyra/weir) | Route model requests across providers, translate protocols with Loom and track spending with Toll. |
| [**atoll**](https://github.com/luminyra/atoll) | Lease and reclaim sandboxes for trusted internal workloads through Isle providers. |
| [**berth**](https://github.com/luminyra/berth) | Install plugins per user or organization and expose approved tools over MCP with Dock. |
| [**coffer**](https://github.com/luminyra/coffer) | Authorize and audit third-party actions without handing credentials to agents. |

## Application platform

Choose services independently. For chat, Pier holds client connections using Moor, while Lark stores messages and syncs devices. For payments, Till uses Book to track prepaid credit.

| Service | Use it to |
| :-- | :-- |
| [**ward**](https://github.com/luminyra/ward) | Manage sign-in, organizations and machine identities for your apps. |
| [**quay**](https://github.com/luminyra/quay) | Put an API gateway in front of gRPC services, configured by one YAML file. |
| [**till**](https://github.com/luminyra/till) | Handle Stripe payments, refunds and prepaid credit. |
| [**crate**](https://github.com/luminyra/crate) | Sign direct upload and download URLs and manage files. |
| [**mast**](https://github.com/luminyra/mast) | Manage feature flags, experiments and event collection. |
| [**beacon**](https://github.com/luminyra/beacon) | Create campaign links and attribute verified outcomes to visits. |
| [**bell**](https://github.com/luminyra/bell) | Schedule notifications around quiet hours and channel preferences. |
| [**pier**](https://github.com/luminyra/pier) | Keep client connections open and forward commands over NATS. |
| [**lark**](https://github.com/luminyra/lark) | Store and deliver chat messages and sync devices after a disconnect. |
| [**murmur**](https://github.com/luminyra/murmur) | Serve posts, comments, reactions and audience-filtered feeds. |
| [**parley**](https://github.com/luminyra/parley) | Run voice and video calls, screen sharing and meetings. |

## Clients and console

| Project | Use it to |
| :-- | :-- |
| [**deck**](https://github.com/luminyra/deck) | Manage apps and services from one web console with Ward sign-in. |
| [**sail**](https://github.com/luminyra/sail) | Connect Dart and Flutter apps to Ward, Pier, Lark and Till. |

For backend integrations, look in each service repository for its Go SDK, API definitions and event contracts. For example, [Ward’s SDK](https://github.com/luminyra/ward/tree/main/sdk) lets a service verify caller identities.

## Developer tools

| Project | Use it to |
| :-- | :-- |
| [**tug**](https://github.com/luminyra/tug) | Run services locally, build remotely, release Go modules and deploy to Linux. |
| [**site**](https://luminyra.dev/en/) | Browse documentation, examples and installation guides in English and Chinese. |

See the [Tug workspace guide](https://github.com/luminyra/tug/tree/v0.3.0/examples/luminyra) to run several services together.

## Get started

Install `coll` to filter and transform a sequence in Go 1.27 or later.

```sh
go get github.com/luminyra/coll@latest
```

```go
labels := coll.Of(1, 2, 3, 4, 5, 6).
	Filter(func(n int) bool { return n%2 == 0 }).
	Map(strconv.Itoa). // a generic method: Seq[int] becomes Seq[string]
	Take(2).
	Collect() // ["2" "4"]
```

Each README says when to use the library and how. The full API, with tested examples, is on [pkg.go.dev](https://pkg.go.dev/search?q=github.com%2Fluminyra).

## Gallery

<details>
<summary>Browse project covers in catalog order</summary>

<table align="center">
  <tr>
    <td align="center" width="25%"><a href="https://github.com/luminyra/errs"><img src="https://images.luminyra.dev/luminyra/github/errs/cover.webp" alt="A cracked wax seal wrapped in parchment and tagged for context." width="200"><br><strong>errs</strong></a></td>
    <td align="center" width="25%"><a href="https://github.com/luminyra/coll"><img src="https://images.luminyra.dev/luminyra/github/coll/cover.webp" alt="A ticket press separates numbered stubs from a strip of illustrated tickets." width="200"><br><strong>coll</strong></a></td>
    <td align="center" width="25%"><a href="https://github.com/luminyra/fp"><img src="https://images.luminyra.dev/luminyra/github/fp/cover.webp" alt="A sage-green mechanical track connects several stages above a coral path." width="200"><br><strong>fp</strong></a></td>
    <td align="center" width="25%"><a href="https://github.com/luminyra/coin"><img src="https://images.luminyra.dev/luminyra/github/coin/cover.webp" alt="A star coin stands between two stacks of coins." width="200"><br><strong>coin</strong></a></td>
  </tr>
  <tr>
    <td align="center" width="25%"><a href="https://github.com/luminyra/rx"><img src="https://images.luminyra.dev/luminyra/github/rx/cover.webp" alt="Indigo and coral signal pulses converge into a single stream." width="200"><br><strong>rx</strong></a></td>
    <td align="center" width="25%"><a href="https://github.com/luminyra/conc"><img src="https://images.luminyra.dev/luminyra/github/conc/cover.webp" alt="A tabletop dispatch fixture meters work with a brass admission bar and parallel tracks." width="200"><br><strong>conc</strong></a></td>
    <td align="center" width="25%"><a href="https://github.com/luminyra/codec"><img src="https://images.luminyra.dev/luminyra/github/codec/cover.webp" alt="A colored-pencil drawing of a hand-cranked printing press feeding a sheet of paper between brass rollers." width="200"><br><strong>codec</strong></a></td>
    <td align="center" width="25%"><a href="https://github.com/luminyra/veto"><img src="https://images.luminyra.dev/luminyra/github/veto/cover-v4.webp" alt="A validator marks one form with a cross and another with a check." width="200"><br><strong>veto</strong></a></td>
  </tr>
  <tr>
    <td align="center" width="25%"><a href="https://github.com/luminyra/mark"><img src="https://images.luminyra.dev/luminyra/github/mark/cover.webp" alt="A teal identification tag hangs from a parcel by a red cord." width="200"><br><strong>mark</strong></a></td>
    <td align="center" width="25%"><a href="https://github.com/luminyra/ioc"><img src="https://images.luminyra.dev/luminyra/github/ioc/cover.webp" alt="An amber joint and a blue block hover above matching sockets." width="200"><br><strong>ioc</strong></a></td>
    <td align="center" width="25%"><a href="https://github.com/luminyra/srv"><img src="https://images.luminyra.dev/luminyra/github/srv/cover.webp?v=2" alt="Three keys of cream, teal and coral joined by a brass bar on a blue base, beside a teal status light." width="200"><br><strong>srv</strong></a></td>
    <td align="center" width="25%"><a href="https://github.com/luminyra/conf"><img src="https://images.luminyra.dev/luminyra/github/conf/cover.webp" alt="A colored-pencil drawing of teal and walnut adjustment dials with brass tabs and a pointer on cream paper." width="200"><br><strong>conf</strong></a></td>
  </tr>
  <tr>
    <td align="center" width="25%"><a href="https://github.com/luminyra/writ"><img src="https://images.luminyra.dev/luminyra/github/writ/cover.webp" alt="A blue quill signs a scroll with a red wax seal." width="200"><br><strong>writ</strong></a></td>
    <td align="center" width="25%"><a href="https://github.com/luminyra/lock"><img src="https://images.luminyra.dev/luminyra/github/lock/cover.webp" alt="A red boat waits behind closed wooden gates in a narrow canal." width="200"><br><strong>lock</strong></a></td>
    <td align="center" width="25%"><a href="https://github.com/luminyra/tick"><img src="https://images.luminyra.dev/luminyra/github/tick/cover-v4.webp" alt="A stopwatch with a red hand and a looping cord." width="200"><br><strong>tick</strong></a></td>
    <td align="center" width="25%"><a href="https://github.com/luminyra/dial"><img src="https://images.luminyra.dev/luminyra/github/dial/cover.webp" alt="A brass sundial on a stone slab casts a long blue shadow." width="200"><br><strong>dial</strong></a></td>
  </tr>
  <tr>
    <td align="center" width="25%"><a href="https://github.com/luminyra/glot"><img src="https://images.luminyra.dev/luminyra/github/glot/cover-v4.webp" alt="Two speech bubbles rise from the facing pages of a dictionary." width="200"><br><strong>glot</strong></a></td>
    <td align="center" width="25%"><a href="https://github.com/luminyra/vane"><img src="https://images.luminyra.dev/luminyra/github/vane/cover-v6.webp" alt="A red pennant streams from a brass weather vane pointing up and to the right." width="200"><br><strong>vane</strong></a></td>
    <td align="center" width="25%"><a href="https://github.com/luminyra/cask"><img src="https://images.luminyra.dev/luminyra/github/cask/cover-v4.webp" alt="Three index cards sit inside an open wooden cask." width="200"><br><strong>cask</strong></a></td>
    <td align="center" width="25%"><a href="https://github.com/luminyra/sieve"><img src="https://images.luminyra.dev/luminyra/github/sieve/cover.webp" alt="A sieve holds red berries while fine grains fall into a blue bowl." width="200"><br><strong>sieve</strong></a></td>
  </tr>
  <tr>
    <td align="center" width="25%"><a href="https://github.com/luminyra/delta"><img src="https://images.luminyra.dev/luminyra/github/delta/cover.webp" alt="A needle and spool sit beside a triangular patch stitched onto teal fabric." width="200"><br><strong>delta</strong></a></td>
    <td align="center" width="25%"><a href="https://github.com/luminyra/memo"><img src="https://images.luminyra.dev/luminyra/github/memo/cover.webp" alt="A golden key rests in an olive cache slot connected to request tags." width="200"><br><strong>memo</strong></a></td>
    <td align="center" width="25%"><a href="https://github.com/luminyra/dove"><img src="https://images.luminyra.dev/luminyra/github/dove/cover-v4.webp" alt="A carrier dove flies along a dotted route with a letter." width="200"><br><strong>dove</strong></a></td>
    <td align="center" width="25%"><a href="https://github.com/luminyra/hail"><img src="https://images.luminyra.dev/luminyra/github/hail/cover-v4.webp" alt="A ringing handbell sends a sequence of echoes across the page." width="200"><br><strong>hail</strong></a></td>
  </tr>
  <tr>
    <td align="center" width="25%"><a href="https://github.com/luminyra/silo"><img src="https://images.luminyra.dev/luminyra/github/silo/cover-v4.webp" alt="Two grain silos share an overhead loading structure." width="200"><br><strong>silo</strong></a></td>
    <td align="center" width="25%"><a href="https://github.com/luminyra/trans"><img src="https://images.luminyra.dev/luminyra/github/trans/cover.webp?v=1" alt="A hand-drawn four-way splitter on paper, with a brass turntable on a blue base and two colored blocks." width="200"><br><strong>trans</strong></a></td>
    <td align="center" width="25%"><a href="https://github.com/luminyra/stamp"><img src="https://images.luminyra.dev/luminyra/github/stamp/cover.webp" alt="A rubber stamp leaves a single check mark on an order slip beside an ink pad." width="200"><br><strong>stamp</strong></a></td>
    <td align="center" width="25%"><a href="https://github.com/luminyra/disc"><img src="https://images.luminyra.dev/luminyra/github/disc/cover-v4.webp" alt="A compass rose and a dotted path cross a paper map." width="200"><br><strong>disc</strong></a></td>
  </tr>
  <tr>
    <td align="center" width="25%"><a href="https://github.com/luminyra/resil"><img src="https://images.luminyra.dev/luminyra/github/resil/cover.webp" alt="A spring-return circuit breaker with separated copper contacts and a timer." width="200"><br><strong>resil</strong></a></td>
    <td align="center" width="25%"><a href="https://github.com/luminyra/seal"><img src="https://images.luminyra.dev/luminyra/github/seal/cover-v4.webp" alt="A checkmark in a wax seal marks a signed letter." width="200"><br><strong>seal</strong></a></td>
    <td align="center" width="25%"><a href="https://github.com/luminyra/badge"><img src="https://images.luminyra.dev/luminyra/github/badge/cover.webp" alt="A green light glows on the door reader beside a staff pass." width="200"><br><strong>badge</strong></a></td>
    <td align="center" width="25%"><a href="https://github.com/luminyra/mint"><img src="https://images.luminyra.dev/luminyra/github/mint/cover-v4.webp" alt="A sprig of mint and a leaf print on a card tied with green ribbon." width="200"><br><strong>mint</strong></a></td>
  </tr>
  <tr>
    <td align="center" width="25%"><a href="https://github.com/luminyra/veil"><img src="https://images.luminyra.dev/luminyra/github/veil/cover.webp" alt="A flowing teal veil lifts to reveal a sealed letter." width="200"><br><strong>veil</strong></a></td>
    <td align="center" width="25%"><a href="https://github.com/luminyra/wake"><img src="https://images.luminyra.dev/luminyra/github/wake/cover.webp" alt="A red paper boat leaves a curved blue wake and a trail of gold flecks." width="200"><br><strong>wake</strong></a></td>
    <td align="center" width="25%"><a href="https://github.com/luminyra/sl"><img src="https://images.luminyra.dev/luminyra/github/sl/cover.webp" alt="A log press processes a paper slip beside labeled log cards." width="200"><br><strong>sl</strong></a></td>
    <td align="center" width="25%"><a href="https://github.com/luminyra/obs"><img src="https://images.luminyra.dev/luminyra/github/obs/cover-v4.webp" alt="A magnifying glass enlarges one point on a trace." width="200"><br><strong>obs</strong></a></td>
  </tr>
  <tr>
    <td align="center" width="25%"><a href="https://github.com/luminyra/ordo"><img src="https://images.luminyra.dev/luminyra/github/ordo/cover-v4.webp" alt="A perforated strip keeps a run of tickets in order." width="200"><br><strong>ordo</strong></a></td>
    <td align="center" width="25%"><a href="https://github.com/luminyra/beam"><img src="https://images.luminyra.dev/luminyra/github/beam/cover-v4.webp" alt="A megaphone broadcasts a notification in widening waves." width="200"><br><strong>beam</strong></a></td>
    <td align="center" width="25%"><a href="https://github.com/luminyra/comb"><img src="https://images.luminyra.dev/luminyra/github/comb/cover-v4.webp" alt="A red comb separates strands of blue thread." width="200"><br><strong>comb</strong></a></td>
    <td align="center" width="25%"><a href="https://github.com/luminyra/keel"><img src="https://images.luminyra.dev/luminyra/github/keel/cover.webp" alt="A wooden sailboat with a coral sail and a deep teal keel visible below the waterline." width="200"><br><strong>keel</strong></a></td>
  </tr>
  <tr>
    <td align="center" width="25%"><a href="https://github.com/luminyra/loom"><img src="https://images.luminyra.dev/luminyra/github/loom/cover-v4.webp" alt="A shuttle weaves separate threads into a patterned cloth." width="200"><br><strong>loom</strong></a></td>
    <td align="center" width="25%"><a href="https://github.com/luminyra/toll"><img src="https://images.luminyra.dev/luminyra/github/toll/cover-v4.webp" alt="An abacus and a folded receipt illustrate usage-based pricing." width="200"><br><strong>toll</strong></a></td>
    <td align="center" width="25%"><a href="https://github.com/luminyra/amber"><img src="https://images.luminyra.dev/luminyra/github/amber/cover.webp" alt="A red fern frond lies inside a polished piece of amber." width="200"><br><strong>amber</strong></a></td>
    <td align="center" width="25%"><a href="https://github.com/luminyra/lore"><img src="https://images.luminyra.dev/luminyra/github/lore/cover.webp" alt="A magnifying glass picks out a highlighted passage in an open book." width="200"><br><strong>lore</strong></a></td>
  </tr>
  <tr>
    <td align="center" width="25%"><a href="https://github.com/luminyra/dock"><img src="https://images.luminyra.dev/luminyra/github/dock/cover.webp" alt="A wrench and a red-handled screwdriver sit in a blue toolbox." width="200"><br><strong>dock</strong></a></td>
    <td align="center" width="25%"><a href="https://github.com/luminyra/isle"><img src="https://images.luminyra.dev/luminyra/github/isle/cover.webp" alt="A pine and a red pennant stand on a small island above the waves." width="200"><br><strong>isle</strong></a></td>
    <td align="center" width="25%"><a href="https://github.com/luminyra/crew"><img src="https://images.luminyra.dev/luminyra/github/crew/cover.webp" alt="Two striped oars cross above a swirl of water." width="200"><br><strong>crew</strong></a></td>
    <td align="center" width="25%"><a href="https://github.com/luminyra/tide"><img src="https://images.luminyra.dev/luminyra/github/tide/cover.webp" alt="Drops fall into a curling wave in a brass hourglass." width="200"><br><strong>tide</strong></a></td>
  </tr>
  <tr>
    <td align="center" width="25%"><a href="https://github.com/luminyra/lane"><img src="https://images.luminyra.dev/luminyra/github/lane/cover-v4.webp" alt="A red car takes one branch of a fork in the road." width="200"><br><strong>lane</strong></a></td>
    <td align="center" width="25%"><a href="https://github.com/luminyra/moor"><img src="https://images.luminyra.dev/luminyra/github/moor/cover-v4.webp" alt="Two lifelines reach a striped lifebuoy from opposite sides." width="200"><br><strong>moor</strong></a></td>
    <td align="center" width="25%"><a href="https://github.com/luminyra/book"><img src="https://images.luminyra.dev/luminyra/github/book/cover.webp" alt="An open account book with a ribbon between two balanced pages." width="200"><br><strong>book</strong></a></td>
    <td align="center" width="25%"><a href="https://github.com/luminyra/fleet"><img src="https://images.luminyra.dev/luminyra/github/fleet/cover.webp" alt="Three sailboats with colorful sails." width="200"><br><strong>fleet</strong></a></td>
  </tr>
  <tr>
    <td align="center" width="25%"><a href="https://github.com/luminyra/weir"><img src="https://images.luminyra.dev/luminyra/github/weir/cover-v4.webp" alt="Water spills over a stone weir as a red leaf floats downstream." width="200"><br><strong>weir</strong></a></td>
    <td align="center" width="25%"><a href="https://github.com/luminyra/atoll"><img src="https://images.luminyra.dev/luminyra/github/atoll/cover.webp" alt="A red sailboat enters a turquoise lagoon through a gap in the reef." width="200"><br><strong>atoll</strong></a></td>
    <td align="center" width="25%"><a href="https://github.com/luminyra/berth"><img src="https://images.luminyra.dev/luminyra/github/berth/cover.webp" alt="Two rowboats are tied to a wooden pier with one berth open." width="200"><br><strong>berth</strong></a></td>
    <td align="center" width="25%"><a href="https://github.com/luminyra/coffer"><img src="https://images.luminyra.dev/luminyra/github/coffer/cover.webp" alt="A paper ticket hangs from a locked indigo chest." width="200"><br><strong>coffer</strong></a></td>
  </tr>
  <tr>
    <td align="center" width="25%"><a href="https://github.com/luminyra/ward"><img src="https://images.luminyra.dev/luminyra/github/ward/cover.webp" alt="A brass lock cylinder and its key rest on a wooden stand." width="200"><br><strong>ward</strong></a></td>
    <td align="center" width="25%"><a href="https://github.com/luminyra/quay"><img src="https://images.luminyra.dev/luminyra/github/quay/cover-v4.webp" alt="A lighthouse guides a paper boat." width="200"><br><strong>quay</strong></a></td>
    <td align="center" width="25%"><a href="https://github.com/luminyra/till"><img src="https://images.luminyra.dev/luminyra/github/till/cover.webp" alt="A brass cash register with its drawer open and three coins on the counter." width="200"><br><strong>till</strong></a></td>
    <td align="center" width="25%"><a href="https://github.com/luminyra/crate"><img src="https://images.luminyra.dev/luminyra/github/crate/cover-v2.webp" alt="Colored brushstrokes surround a wooden shipping crate holding a teal bundle on a low platform." width="200"><br><strong>crate</strong></a></td>
  </tr>
  <tr>
    <td align="center" width="25%"><a href="https://github.com/luminyra/mast"><img src="https://images.luminyra.dev/luminyra/github/mast/cover.webp" alt="Two signal flags fly from the brass yardarm of a wooden mast." width="200"><br><strong>mast</strong></a></td>
    <td align="center" width="25%"><a href="https://github.com/luminyra/beacon"><img src="https://images.luminyra.dev/luminyra/github/beacon/cover.webp" alt="A red and white lighthouse above the waves." width="200"><br><strong>beacon</strong></a></td>
    <td align="center" width="25%"><a href="https://github.com/luminyra/bell"><img src="https://images.luminyra.dev/luminyra/github/bell/cover.webp" alt="Envelopes fan out from a brass bell with a red bow." width="200"><br><strong>bell</strong></a></td>
    <td align="center" width="25%"><a href="https://github.com/luminyra/pier"><img src="https://images.luminyra.dev/luminyra/github/pier/cover-v4.webp" alt="A mooring line stays looped around a red bollard as the water moves." width="200"><br><strong>pier</strong></a></td>
  </tr>
  <tr>
    <td align="center" width="25%"><a href="https://github.com/luminyra/lark"><img src="https://images.luminyra.dev/luminyra/github/lark/cover-v4.webp" alt="A singing skylark sends speech bubbles along a curved line like musical notes." width="200"><br><strong>lark</strong></a></td>
    <td align="center" width="25%"><a href="https://github.com/luminyra/murmur"><img src="https://images.luminyra.dev/luminyra/github/murmur/cover-v2.webp" alt="Colored arcs frame three ceramic speech bubbles in teal, coral and gold." width="200"><br><strong>murmur</strong></a></td>
    <td align="center" width="25%"><a href="https://github.com/luminyra/parley"><img src="https://images.luminyra.dev/luminyra/github/parley/cover.webp" alt="Two brass speaking horns facing each other." width="200"><br><strong>parley</strong></a></td>
    <td align="center" width="25%"><a href="https://github.com/luminyra/deck"><img src="https://images.luminyra.dev/luminyra/github/deck/cover.webp" alt="A wooden helm with a compass star, two gauges and a pair of red levers." width="200"><br><strong>deck</strong></a></td>
  </tr>
  <tr>
    <td align="center" width="25%"><a href="https://github.com/luminyra/sail"><img src="https://images.luminyra.dev/luminyra/github/sail/cover.webp" alt="A paper boat with a coral sail rides a blue wave, trailing a dotted line." width="200"><br><strong>sail</strong></a></td>
    <td align="center" width="25%"><a href="https://github.com/luminyra/tug"><img src="https://images.luminyra.dev/luminyra/github/tug/cover.webp" alt="A tugboat tows a barge carrying two wooden crates." width="200"><br><strong>tug</strong></a></td>
  </tr>
</table>
</details>

<p align="center">
  <a href="https://github.com/luminyra/.github/blob/main/CONTRIBUTING.md">Contributing</a>
  &nbsp;&nbsp;·&nbsp;&nbsp;
  <a href="https://github.com/luminyra/.github/blob/main/SUPPORT.md">Getting help</a>
  &nbsp;&nbsp;·&nbsp;&nbsp;
  <a href="https://github.com/luminyra/.github/blob/main/SECURITY.md">Security</a>
  &nbsp;&nbsp;·&nbsp;&nbsp;
  <a href="https://github.com/luminyra/.github/blob/main/CODE_OF_CONDUCT.md">Code of conduct</a>
  <br>
  <sub>Everything is released under the MIT License.</sub>
</p>
