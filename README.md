# Atlify Apple

> Shared SwiftUI design system (`AtlifyKit`) and BoltFFI XCFramework build tooling for iOS and macOS Atlify Labs clients.

[atlify.com](https://atlify.com/#platform) · [Mobile Spec](https://github.com/atlifylabs/standards/blob/main/design/MOBILE.md) · `Apache-2.0`

---

## Components

| Module / Script | Responsibility |
|---|---|
| `AtlifyPalette` | Monochrome Light and Dark color tokens matching `atlify-gpui`, `com.atlify:ui`, and `@atlify/ui` |
| `AtlifyLog` | PII-safe redaction stripping `atlify_*` relay tokens and `atlify1_*` tickets before `os_log` |
| `AtlifyTicketParser` | Prefix and structure validation for RFC-0002 `atlify1_...` QR pairing and workspace tickets |
| `scripts/build-xcframework.sh` | Reusable BoltFFI 0.32 to `.xcframework` build template with `--remap-path-prefix` |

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
