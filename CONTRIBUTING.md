# Contributing

The [pass-extension](https://github.com/pass-extension) organization hosts extensions for [pass](https://www.passwordstore.org/). This page explains how to ask for a new extension to be included.

## Proposal

Open a pull request on <https://github.com/pass-extension/pass-extension.org>. The extension must meet the [requirements](#requirements), and the pull request must add it to the website as described in [Website](#website). To discuss an idea before doing this work, open an issue first.

The pull request description gives:

1. The extension name and repository URL.
1. What it does, in one sentence.
1. Who will maintain it.
1. Why it matters: the problem it solves, and for whom.

Not every pass extension is meant to join the organization. It gathers a small set of extensions that many pass users need, and that are maintained for the long term. A proposal is more likely to be accepted when the extension:

- Solves a common need, not a personal workflow.
- Does not duplicate an extension already in the organization.
- Is already used.
- Handles secrets carefully: an extension runs with access to the whole password store.

An extension that is not accepted can still live in its own repository: pass loads any extension, wherever it is hosted.

Once accepted, the author is invited to join the organization, so they can transfer the repository to it. The author keeps ownership of the repository after the transfer. The repository is transferred to the organization on GitHub as `pass-<name>`, and mirrored on GitLab under the same name. The pull request is merged after the transfer.

## Requirements

The extension must, before the pull request is opened:

1. Be a pass extension: a `<name>.bash` file loaded by `pass <name>`, as described in the EXTENSIONS section of `pass(1)`.
1. Be free software, under any free software license.
1. Have a `README.md`.
1. Have a man page.
1. Have a test suite.
1. Have tab completion, at least for bash.

## Website

Each extension gets a page at `pass-extension.org/<name>/` built from its `README.md`, and its man pages under `pass-extension.org/man/`. The pull request makes these changes:

1. Add a `[[params.extensions]]` entry to `hugo.toml`, with its `slug` (`<name>` for the `pass-<name>` repository) and a one-line `description`.
1. Add the logo as `static/logo/<name>.svg`, in the grey palette of the other logos.

The page keeps the README from its first level-2 (`##`) heading: put the logo, badges and title above it. Every man page in `share/man/man1/` is converted to HTML: pandoc markdown (`.md`) is supported, groff (`.1`) works too.

Additional documentation, such as guides too long for the README, can be written in this repository as `content/<name>/<page>.md`, and linked from the README as `https://pass-extension.org/<name>/<page>/`.