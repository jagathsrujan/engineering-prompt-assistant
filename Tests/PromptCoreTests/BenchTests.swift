import XCTest
@testable import PromptCore

final class BenchTests: XCTestCase {
    private func sample() -> Bench {
        var b = Bench()
        b.original = "Reduce by 0.50 mm. Don't move J2."
        b.observations = "Unconfirmed board B"
        b.draft = "  Reduce by 0.50 mm. Do not move J2.  "
        return b
    }

    func testDraftOnly() {
        let b = sample()
        XCTAssertNil(b.copyText(reviewed: nil))
        XCTAssertEqual(b.copyText(reviewed: b), "Reduce by 0.50 mm. Do not move J2.")
        XCTAssertEqual(b.flags.count, 1)
    }

    func testChangesInvalidateReview() {
        let b = sample()
        for key in [\Bench.target, \.original, \.confirmed, \.observations, \.draft, \.question] {
            var edited = b
            edited[keyPath: key] += " revision"
            XCTAssertNil(edited.copyText(reviewed: b))
        }
    }

    func testIncompleteOrAmbiguous() {
        var b = Bench()
        XCTAssertNil(b.copyText(reviewed: b))
        b = sample()
        b.question = "Which J2?"
        XCTAssertNil(b.copyText(reviewed: b))
        b.question = ""
        b.original = "   "
        XCTAssertNil(b.copyText(reviewed: b))
    }

    func testWarnings() {
        var b = sample()
        b.observations = ""
        XCTAssertTrue(b.flags.isEmpty)
        b.draft = "Reduce to 0.5 mil. Move J2."
        XCTAssertEqual(b.flags.count, 3)
        b.original = "Keep −0.50 mm"
        b.draft = "Keep 0.50 mm"
        XCTAssertEqual(b.flags.count, 1)
    }

    func testInstructionsBundled() throws {
        XCTAssertTrue(try Bench.skydiveInstructions().contains("Bench draft"))
    }
}
