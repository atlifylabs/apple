# <picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/atlifylabs/standards/main/assets/logos/atlify-dark.svg"><img src="https://raw.githubusercontent.com/atlifylabs/standards/main/assets/logos/atlify-light.svg" width="40" height="40" align="center" alt=""></picture> Atlify Apple

> AtlifyKit gives iOS and macOS apps a shared palette, pairing ticket checks and tools to keep private data out of logs.

[atlify.com](https://atlify.com/#platform) · [Mobile Spec](https://github.com/atlifylabs/standards/blob/main/design/MOBILE.md) · `Apache-2.0`

---

## Components

| Module / Script | Responsibility |
|---|---|
| `AtlifyPalette` | Monochrome Light and Dark color tokens matching `atlify-gpui`, `com.atlify:ui`, and `@atlify/ui` |
| `AtlifyLog` | Redacts Atlify relay tokens and `atlify1_`, `skriv-pair:` and `ab1_` tickets in diagnostic text |
| `AtlifyTicketFormat.isValidShape` | Checks the prefix and alphabet. Signature and expiry checks belong in the Rust ticket verifier |
| `scripts/build-xcframework.sh` | Reusable BoltFFI to `.xcframework` build template with `--remap-path-prefix` |

## Quickstart

Add `AtlifyKit` to an XcodeGen project (`apps/ios/project.yml`):

```yaml
packages:
  AtlifyKit:
    url: https://github.com/atlifylabs/apple
    from: 0.1.0
    # For local development against a sibling checkout:
    # path: ../../../apple
```

Run Swift package unit tests on macOS:

```bash
swift test
```

## License

Apache-2.0. See [LICENSE](./LICENSE).
