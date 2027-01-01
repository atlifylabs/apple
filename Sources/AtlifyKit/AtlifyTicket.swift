import Foundation

/// RFC-0002 ticket format helpers and PII-safe diagnostic redaction for Apple platforms.
public enum AtlifyTicketFormat {
    public static let prefix = "atlify1_"

    /// Returns true if `raw` looks like a canonical `atlify1_` signed pairing/invite ticket.
    public static func isValidShape(_ raw: String) -> Bool {
        let trimmed = raw.trimmingCharacters(in: .whitespacesAndNewlines)
        guard trimmed.hasPrefix(prefix) else { return false }
        let payload = trimmed.dropFirst(prefix.count)
        guard payload.count >= 16 else { return false }
        return payload.allSatisfy { ch in
            ch.isASCII && (ch.isLetter || ch.isNumber || ch == "-" || ch == "_")
        }
    }
}

public enum AtlifyLog {
    /// Redact credentials and tickets even in URLs, JSON and multiline diagnostics.
    public static func redact(_ input: String) -> String {
        input.replacingOccurrences(
            of: #"(?:atlify1?_|ab1_|skriv-pair:)[A-Za-z0-9_-]+"#,
            with: "[REDACTED]",
            options: .regularExpression
        )
    }
}
