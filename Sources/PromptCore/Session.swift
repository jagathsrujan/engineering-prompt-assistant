/// Sessions from other conversations belong in separately labelled advisories.
/// Never use a timestamp to choose the destination of a draft.
public struct Session: Hashable, Sendable {
    public let project: String
    public let worktree: String
    public let app: String
    public let thread: String
    public let agent: String

    public init?(project: String, worktree: String, app: String, thread: String, agent: String) {
        guard [project, worktree, app, thread, agent].allSatisfy({
            !$0.allSatisfy { $0.isWhitespace }
        }) else { return nil }
        self.project = project
        self.worktree = worktree
        self.app = app
        self.thread = thread
        self.agent = agent
    }

    public static func resolve(pinned: Session?, observed: Set<Session>) -> Session? {
        guard let pinned, observed.contains(pinned) else { return nil }
        return pinned
    }
}
