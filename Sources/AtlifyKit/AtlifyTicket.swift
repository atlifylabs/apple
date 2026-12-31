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
    /// Strips Atlify relay tokens (`atlify_*`) and pairing tickets (`atlify1_*`) from log messages.
    public static func redact(_ input: String) -> String {
        input
            .split(separator: " ", omittingEmptySubsequences: false)
            .map { token -> String in
                let s = String(token)
                if s.hasPrefix("atlify_") || s.hasPrefix("atlify1_") {
                    return "[REDACTED]"
                }
                return s
            }
            .joined(separator: " ")
    }
}
