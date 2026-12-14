import XCTest
@testable import PromptCore

final class PromptCoreTests: XCTestCase {
    private func decode(_ json: String) throws -> Review {
        try Review(json: Data(json.utf8), suppliedIDs: ["board-C"])
    }

    func testReviewNoteNeverInserted() throws {
        let review = try decode(#"{"prompt":"Check J2.","question":"","review_note":"Old report.","evidence":["board-C"]}"#)
        XCTAssertEqual(review.insertableText, "Check J2.")
        XCTAssertEqual(review.reviewNote, "Old report.")
    }

    func testQuestionCannotBeInserted() throws {
        let review = try decode(#"{"prompt":" ","question":"Which unit?","review_note":"","evidence":[]}"#)
        XCTAssertNil(review.insertableText)
        XCTAssertEqual(review.content, .question("Which unit?"))
    }

    func testInvalidResponses() {
        for json in [
            "{}",
            #"{"prompt":"Yes","question":"Which?","review_note":"","evidence":[]}"#,
            #"{"prompt":" ","question":"","review_note":"","evidence":[]}"#,
            #"{"prompt":"Check.","question":"","review_note":"","evidence":["board-B"]}"#
        ] {
            XCTAssertThrowsError(try decode(json))
        }
    }

    func testPinnedThreadWinsOverBackgroundActivity() throws {
        let a = try XCTUnwrap(Session(project: "case", worktree: "main", app: "codex", thread: "A", agent: "main"))
        let b = try XCTUnwrap(Session(project: "case", worktree: "main", app: "codex", thread: "B", agent: "main"))
        let c = try XCTUnwrap(Session(project: "board", worktree: "main", app: "codex", thread: "A", agent: "main"))
        XCTAssertEqual(Session.resolve(pinned: a, observed: [a, b, c]), a)
        XCTAssertNil(Session.resolve(pinned: a, observed: [b, c]))
        XCTAssertNil(Session.resolve(pinned: nil, observed: [b]))
        XCTAssertNil(Session(project: "case", worktree: "main", app: "codex", thread: " ", agent: "main"))
    }

    func testEditorInstructionsBundled() throws {
        XCTAssertTrue(try EditorInstructions.load().contains("review_note"))
    }

    // Validate the corpus structure only. This does not grade any model.
    func testEvaluationFixtures() throws {
        struct Corpus: Decodable { let cases: [[String: String]] }
        let url = try XCTUnwrap(Bundle.module.url(forResource: "engineering", withExtension: "json"))
        let items = try JSONDecoder().decode(Corpus.self, from: Data(contentsOf: url)).cases
        XCTAssertGreaterThanOrEqual(items.count, 18)
        XCTAssertEqual(Set(items.compactMap { $0["id"] }).count, items.count)
        for item in items {
            for key in ["id", "domain", "context", "transcript", "expected_mode", "required", "failure"] {
                XCTAssertFalse(try XCTUnwrap(item[key]).isEmpty)
            }
        }
    }
}
