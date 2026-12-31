# luminyra/.github

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://images.luminyra.dev/luminyra/brand/profile-dark.webp">
  <img alt="Luminyra portrait with warm dry-brush strokes." src="https://images.luminyra.dev/luminyra/brand/profile-light.webp" width="100%">
</picture>

This repository maintains Luminyra’s public profile and shared community files. To find a library, visit the [Luminyra organization profile](https://github.com/luminyra).

## Shared files

| File | Purpose |
| --- | --- |
| [`profile/README.md`](profile/README.md) | Introduces the libraries on the organization profile. |
| [`sdk/`](sdk) | Maintains the shared SDK generator and contract test template. Generated SDK source is published inside each service repository under `sdk/<language>`. |
| [`SDK_RELEASES.md`](SDK_RELEASES.md) | Defines SDK package versions, Go module paths and language-specific release tags. |
| [`DEVELOPMENT.md`](DEVELOPMENT.md) | Sets the rules for maintainers and their agents, in Chinese: commits, checks, dependency updates and releases. |
| [`CONTRIBUTING.md`](CONTRIBUTING.md) | Explains how to contribute and which checks to run. |
| [`CODE_OF_CONDUCT.md`](CODE_OF_CONDUCT.md) | Describes community expectations and how to report concerns. |
| [`SECURITY.md`](SECURITY.md) | Explains how to report vulnerabilities privately. |
| [`SUPPORT.md`](SUPPORT.md) | Shows where to get help with a library. |
| [`ISSUE_TEMPLATE/`](ISSUE_TEMPLATE) | Provides forms for bug reports, feature requests, and questions. |
| [`PULL_REQUEST_TEMPLATE.md`](PULL_REQUEST_TEMPLATE.md) | Provides a checklist for opening a pull request. |

## How GitHub applies defaults

GitHub uses a shared community file when a repository has no file of that type. For files that support multiple locations, GitHub checks `.github/`, the repository root, then `docs/`. A valid issue template or configuration in the repository’s own `.github/ISSUE_TEMPLATE/` replaces the shared set.

Manage CI workflows and Dependabot settings in each library repository. See [GitHub’s default community file rules](https://docs.github.com/en/communities/setting-up-your-project-for-healthy-contributions/creating-a-default-community-health-file).

## Required settings

- Keep this repository public so GitHub can display the organization profile and apply the shared defaults.
- Enable private vulnerability reporting for each library repository to offer GitHub’s form alongside the [security email](SECURITY.md#reporting-a-vulnerability).
- Route `conduct@luminyra.dev` to a maintainer’s mailbox through Cloudflare Email Routing.

## Maintain the profile and defaults

### Add a library

Add it to the [profile’s library table](profile/README.md#choose-a-library). Copy `.github/workflows/ci.yml`, `.github/dependabot.yml`, and `Makefile` from an existing library. Use the shared community files.

### Change the client generator

Each service vendors the shared generator under `sdk/typescript/tool`, so SDK generation works offline. Edit the canonical generator here, then run `sdk/sync.sh` with the service repositories beside this repository and `npm ci` done in each service's `sdk/typescript`. The script copies the generator and regenerates the service-owned SDK directories. The [SDK workflow](.github/workflows/sdk.yml) fails when a service copy differs, so update the generator copy and generated SDK source together.

### Replace the banners

Download `profile-light.webp` and `profile-dark.webp` from `https://images.luminyra.dev/luminyra/brand/` and edit them. Upload them to the R2 bucket `luminyra-images` under `luminyra/brand/`. Keep the filenames and dimensions so both READMEs can select the light or dark version.

### Update a contribution rule

Edit [`CONTRIBUTING.md`](CONTRIBUTING.md) and any matching item in the [pull request checklist](PULL_REQUEST_TEMPLATE.md). Update each library’s CI workflow and Makefile when changing a rule they enforce, such as the coverage threshold.

## Preview the profile

From this repository’s root, use GitHub’s Markdown API to generate a local HTML preview.

```sh
jq -Rs '{text: ., mode: "gfm", context: "luminyra/.github"}' profile/README.md \
  | curl --fail-with-body --silent --show-error \
      -H 'Accept: application/vnd.github+json' \
      -H 'Content-Type: application/json' \
      --data-binary @- https://api.github.com/markdown > preview.html
```

After publishing changes to the shared forms, check them from **New issue** in a library repository.
