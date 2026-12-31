import XCTest
@testable import AtlifyKit

final class AtlifyKitTests: XCTestCase {
    func testTicketShapeValidation() {
        XCTAssertTrue(AtlifyTicketFormat.isValidShape("atlify1_ABCDEFGHIJKLMNOP1234"))
        XCTAssertFalse(AtlifyTicketFormat.isValidShape("ab1_legacy"))
        XCTAssertFalse(AtlifyTicketFormat.isValidShape("atlify1_short"))
    }

    func testLogRedaction() {
        let fakeToken = "atlify_tavle_" + "0123456789abcdef"
        let out = AtlifyLog.redact("pair atlify1_secretTicket12345678 relay \(fakeToken) ok")
        XCTAssertEqual(out, "pair [REDACTED] relay [REDACTED] ok")
    }
}
