# Upgrading an existing service database

These routes cover specific starting versions of the Luminyra services.
For an empty database use the service's normal setup. Keep the service
binary, configuration, keys and database backup together for rollback.

## Before starting the new binary

1. Identify the **installed schema** in the database and schema used by
   each service. Check the full checksum against the SQL files of its
   release. Stop if a migration is unfinished, the checksum is unknown or
   the database includes manual changes that have not been reviewed.
2. Stop writers, including background workers. Drain pending payments,
   refunds and sandbox leases where applicable. Take a backup, test its
   restore and rehearse the upgrade on a copy without live providers.
3. Follow only the route that matches the starting database. Complete all
   SQL in the documented order before importing configuration. An import
   of apps and settings does not move business data. Never clear the
   migration ledger or edit its checksums to skip a check.
4. Before resuming writes, verify the rows and totals against the backup,
   start twice and check that no migrations remain. If the upgrade fails,
   keep traffic stopped and restore the paired backup and old configuration.
   After new writes, restoring a backup alone would lose those writes.

Inspect the ledger with a read-only connection to the service schema.

```sql
SELECT current_database(), current_schema();
SELECT version, name, checksum, finished_at
FROM cask_migrations ORDER BY version;
```

## Known routes

The versions below identify the **source** database. A successful SQL
upgrade does not establish that two releases may serve traffic together.

| Service | Source | Procedure and checks |
| --- | --- | --- |
| ward | v0.27.0 | Follow [v0.28.0](https://github.com/luminyra/ward/blob/main/CHANGELOG.md). Verify accounts and sessions. Old delegations are removed. Recreate needed grants in coffer. |
| till | v0.13.0 | Run all three blocks in [v0.14.0](https://github.com/luminyra/till/blob/main/CHANGELOG.md) before importing settings. Reconcile payments, refunds, credit and both sides of the ledger. |
| bell | v0.11.0 | Complete both steps in [v0.12.0](https://github.com/luminyra/bell/blob/main/CHANGELOG.md) before importing apps and templates. Check delivery state and channel settings. |
| mast | v0.3.0 | Follow [v0.4.0](https://github.com/luminyra/mast/blob/main/CHANGELOG.md) in order. Import apps after the SQL. Check environment keys and missed deletions. |
| lark | v0.17.0 | Run the [one-time upgrade](https://github.com/luminyra/lark#moving-apps-out-of-the-file) before importing apps. Verify conversations, members and message history. |
| crate | v0.1.0 | Verify the single original bucket and endpoint. Follow the [one-time upgrade and import](https://github.com/luminyra/crate#moving-apps-out-of-the-file). Compare ready files, bytes and sample objects. Purged uploads cannot be counted. |
| berth | v0.1.0 | Run the [one-time upgrade](https://github.com/luminyra/berth/blob/main/scripts/upgrade-v0.1.0.sql) on the service schema. Verify the running approvals index. |
| ward, till, lark, weir | v0.29.0, v0.15.0, v0.19.0, v0.32.0 respectively | Use the embedded migrations for the matching service. Follow the release notes for configuration changes. |

## Historical data that needs special handling

The next three routes are offline conversions for exact source checksums.
Each takes migration locks and runs in one transaction. Rehearse on a
restored copy first. Keep the old configuration, external evidence and a
verified backup until the new service is accepted.

| Service | Source | Procedure and limits |
| --- | --- | --- |
| murmur | v0.1.0 | Drain the old event and webhook queues. Run the [one-time SQL and import](https://github.com/luminyra/murmur#moving-apps-out-of-the-file). The old database has no per-reaction privacy history. All old reactions stay private and public counts start empty. Daily counts cover retained rows only. |
| atoll | v0.1.0 | Drain leases on the old controller and verify the original backend has no live sandbox or outstanding request. Supply the binding, revision and evidence reference to the [offline command](https://github.com/luminyra/atoll#upgrade-from-v010). Closed leases, resolutions, binding and migration receipt remain read-only. Revalidate the backend, publish templates and check quotas before reopening admissions. |
| coffer | v0.3.0 | Keep the original digest key and every encryption key. Run the [offline preview and conversion](https://github.com/luminyra/coffer#upgrade-from-v030). Compare the archived unchained audit events to the backup and verify the new chains. Check newly disabled credentials, reconcile unknown calls and issue grants explicitly. Results and parameters are subject to retention. |

## Deletion events

Keep app deletions paused while versions are mixed. Check the database
upgrade routes above separately. The following revisions introduce
`app.deleted` support. A commit ID identifies the required change, not
a published release. Verify that the build you deploy contains it.

| Component | Revision with support | Earlier tag without support |
| --- | --- | --- |
| ward/event | `ff65448634e4` | `event/v0.5.0` |
| ward/sdk | `4ef11d00e872` | `sdk/v0.11.0` |
| atoll | `v0.11.0` | `v0.10.0` |
| weir | `v0.35.0` | `v0.34.0` |
| bell | `ee98971` | `v0.13.0` |
| coffer | `6dafae8` | `v0.13.0` |
| crate | `acc8275` | `v0.3.0` |
| lark | `b38cb7e` | `v0.19.0` |
| mast | `6168b3d` | `v0.5.0` |
| murmur | `e9fd38b` | `v0.3.0` |
| till | `61ca912` | `v0.15.0` |
| ward (publisher) | `7fdb540` | `v0.29.0` |

1. Build against the event module and SDK above or later revisions.
   Upgrade **all replicas of every deployed consumer first**. Older
   replicas may acknowledge a deletion without processing it.
2. Verify each consumer can reach ward to confirm that an app is gone.
   For NATS, check the platform stream and consumer permissions. With
   the default subjects, lark and weir subscribe to `ward.events.*.app.>`
   under `<ward.events.group>-apps`, and crate subscribes to
   `ward.events.*.app.deleted`. Where webhooks are used, subscribe a
   configuration-level webhook to `app.deleted` or all events. An app's
   own webhook disappears with the app.
3. Upgrade **ward last**. Rehearse with a disposable app in an isolated
   deployment. Confirm that the event arrives, cleanup finishes and
   redelivery does not repeat an external action. Check retained data
   according to each service's policy, including till's ledger and
   weir's usage records.
4. Reconcile previous deletions against ward before resuming deletions.
   The publisher does not backfill them. If a consumer is rolled back,
   pause deletions again until all replicas can process the event.
