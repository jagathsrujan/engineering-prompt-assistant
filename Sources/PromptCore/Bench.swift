import Foundation

/// Ephemeral user-visible fields. No session lookup or access to other apps.
public struct Bench: Equatable, Sendable {
    public var target = "Unassigned"
    public var original = ""
    public var confirmed = ""
    public var observations = ""
    public var draft = ""
    public var question = ""

    public init() {}

    public static func skydiveInstructions() throws -> String {
        guard let url = Bundle.module.url(forResource: "Skydive", withExtension: "txt")
        else { throw ReviewError.missingInstructions }
        return try String(contentsOf: url, encoding: .utf8)
    }

    private func blank(_ text: String) -> Bool {
        text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    public var pending: String? {
        if !blank(question) { return "Resolve the question and clear it before review." }
        if blank(original) { return "Add your original request to begin." }
        if blank(draft) { return "Ask Skydive to draft here, or type a proposal." }
        return nil
    }

    /// Editing any field invalidates the old review, including a change of target.
    public func copyText(reviewed: Bench?) -> String? {
        guard self == reviewed, pending == nil else { return nil }
        return draft.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    /// Small, deliberately conservative checks. These are prompts for human review.
    public var flags: [String] {
        guard !blank(original), !blank(draft) else { return [] }
        var result: [String] = []
        let quantity = #"(?<![\p{L}\d])(?:[+−\-±]\s*)?(?:\d+(?:\.\d+)?|\.\d+)\s*(?:mm|cm|mil|inches|inch|µm|kΩ|Ω|mV|V|MPa|Pa|kg|Nm|N|m|g|°|%)(?![\p{L}])"#
        func values(_ text: String) -> [String] {
            guard let re = try? NSRegularExpression(pattern: quantity) else { return [] }
            return re.matches(in: text, range: NSRange(text.startIndex..., in: text))
                .compactMap { Range($0.range, in: text) }
                .map { text[$0].filter { !$0.isWhitespace } }.sorted()
        }
        if values(original) != values(draft) {
            result.append("Compare measurements, units and precision.")
        }
        func has(_ text: String, _ pattern: String) -> Bool {
            text.range(of: pattern, options: [.regularExpression, .caseInsensitive]) != nil
        }
        let constraint = #"\b(don['’]t|never|without|do not|must not|no edits?|leave unchanged)\b"#
        if has(original, constraint) && !has(draft, constraint) {
            result.append("Check that exclusions are preserved.")
        }
        if has(original, #"\bby\s+[+−\-]?\d"#) && has(draft, #"\bto\s+[+−\-]?\d"#)
            && !has(draft, #"\bby\s+[+−\-]?\d"#) {
            result.append("Check “by” versus “to”.")
        }
        if !blank(observations) { result.append("Verify screen clues independently.") }
        return result
    }
}
