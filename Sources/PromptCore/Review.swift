import Foundation

public enum ReviewError: Error, Equatable {
    case invalidChoice
    case unknownEvidence(String)
    case missingInstructions
}

/// The app can insert only a draft. A question and review notes stay in the panel.
public struct Review: Equatable, Sendable {
    public enum Content: Equatable, Sendable {
        case draft(String)
        case question(String)
    }

    public let content: Content
    public let reviewNote: String
    public let evidence: [String]

    private struct Response: Decodable {
        let prompt: String
        let question: String
        let review_note: String
        let evidence: [String]
    }

    public init(json: Data, suppliedIDs: Set<String>) throws {
        let response = try JSONDecoder().decode(Response.self, from: json)
        let draft = response.prompt.trimmingCharacters(in: .whitespacesAndNewlines)
        let question = response.question.trimmingCharacters(in: .whitespacesAndNewlines)
        switch (draft.isEmpty, question.isEmpty) {
        case (false, true): content = .draft(draft)
        case (true, false): content = .question(question)
        default: throw ReviewError.invalidChoice
        }
        for id in response.evidence where id.isEmpty || !suppliedIDs.contains(id) {
            throw ReviewError.unknownEvidence(id)
        }
        reviewNote = response.review_note
        evidence = response.evidence
    }

    public var insertableText: String? {
        guard case let .draft(text) = content else { return nil }
        return text
    }
}

public enum EditorInstructions {
    public static func load() throws -> String {
        guard let url = Bundle.module.url(forResource: "Engineering-Prompt-Editor", withExtension: "txt")
        else { throw ReviewError.missingInstructions }
        return try String(contentsOf: url, encoding: .utf8)
    }
}
