# Atlify Apple (`atlifylabs/apple`)

Shared SwiftUI design system (`AtlifyKit`) and BoltFFI XCFramework tooling for iOS and Apple-platform Atlify Labs clients (`tavle`, future `lytt`, `gnist`, and Wave 3 apps).

- **Website:** [atlify.com/#platform](https://atlify.com/#platform)
- **License:** Apache-2.0

## What's Included

- **`AtlifyPalette`**: Quiet monochrome Light/Dark tokens matching `atlify-gpui` and `com.atlify:ui`.
- **`AtlifyLog`**: PII-safe redaction helpers stripping `atlify_*` relay tokens and `atlify1_*` tickets before `os_log`.
- **`AtlifyTicketParser`**: Prefix and format validation for RFC-0002 `atlify1_...` QR pairing & workspace invite tickets.
- **`scripts/build-xcframework.sh`**: Reusable BoltFFI 0.32 -> iOS `.xcframework` build template with `--remap-path-prefix`.

## Usage in XcodeGen (`apps/ios/project.yml`)

```yaml
packages:
  AtlifyKit:
    url: https://github.com/atlifylabs/apple
    from: 0.1.0
    # For live local development against a sibling checkout:
    # path: ../../../apple
```

## License

Apache-2.0. See [LICENSE](./LICENSE).
