import XCTest
@testable import AtlifyKit

final class AtlifyKitTests: XCTestCase {
    func testTicketShapeValidation() {
        XCTAssertTrue(AtlifyTicketFormat.isValidShape("atlify1_ABCDEFGHIJKLMNOP1234"))
        XCTAssertFalse(AtlifyTicketFormat.isValidShape("ab1_legacy"))
        XCTAssertFalse(AtlifyTicketFormat.isValidShape("atlify1_short"))
    }

    func testStructuredAndLegacyFields() {
        let log = "🔒 token=atlify_test-key,\t\"invite\":\"ab1_m-N\"\n(skriv-pair:abc23) ?t=atlify1_a_B&ok"
        let expected = "🔒 token=[REDACTED],\t\"invite\":\"[REDACTED]\"\n([REDACTED]) ?t=[REDACTED]&ok"
        XCTAssertEqual(AtlifyLog.redact(log), expected)
        XCTAssertEqual(AtlifyLog.redact(expected), expected)
    }

    func testLogRedaction() {
        let fakeToken = "atlify_tavle_" + "0123456789abcdef"
        let out = AtlifyLog.redact("pair atlify1_secretTicket12345678 relay \(fakeToken) ok")
        XCTAssertEqual(out, "pair [REDACTED] relay [REDACTED] ok")
    }
}
