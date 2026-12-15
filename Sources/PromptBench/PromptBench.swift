import AppKit
import SwiftUI
import PromptCore

@main
struct PromptBenchApp: App {
    init() {
        if CommandLine.arguments.contains("--check-resources") {
            do {
                guard try !Bench.skydiveInstructions().isEmpty,
                      try !EditorInstructions.load().isEmpty else { exit(1) }
                print("Both instruction resources loaded.")
                exit(0)
            } catch { print(error); exit(1) }
        }
        if let i = CommandLine.arguments.firstIndex(of: "--render-example"),
           CommandLine.arguments.indices.contains(i + 1) {
            let view = NSHostingView(rootView: BenchView(initial: .example))
            view.frame = NSRect(x: 0, y: 0, width: 940, height: 610)
            view.layoutSubtreeIfNeeded()
            guard let bitmap = view.bitmapImageRepForCachingDisplay(in: view.bounds) else { exit(1) }
            view.cacheDisplay(in: view.bounds, to: bitmap)
            do {
                guard let png = bitmap.representation(using: .png, properties: [:]) else { exit(1) }
                try png.write(to: URL(fileURLWithPath: CommandLine.arguments[i + 1]))
                exit(0)
            } catch { print(error); exit(1) }
        }
    }

    var body: some Scene {
        Window("Prompt Bench", id: "bench") {
            BenchView(initial: Bench())
                .onAppear {
                    NSApp.setActivationPolicy(.regular)
                    NSApp.activate(ignoringOtherApps: true)
                }
        }.defaultSize(width: 940, height: 610)
    }
}

extension Bench {
    static var example: Bench {
        var b = Bench()
        b.target = "Claude Code"
        b.original = "Can we lower the lid by 2 mm, sorry, 1 mm? Just check if the board still fits. Don't change anything."
        b.confirmed = "Enclosure lid, revision C. Keep the board and mounting points fixed."
        b.observations = "The visible fit report appears to reference revision B. Confirm before relying on it."
        b.draft = "Check whether reducing the revision C lid height by 1 mm would leave enough clearance for the existing board. Keep the mounting points fixed. Report any conflicts without modifying the design."
        return b
    }
}

struct BenchView: View {
    @State private var bench: Bench
    @State private var reviewed: Bench?
    @State private var showSetup = false
    @State private var showReset = false
    @State private var feedback = ""
    @State private var setupMessage = ""
    @State private var instructions = ""

    init(initial: Bench) {
        _bench = State(initialValue: initial)
    }

    private func copy(_ text: String) -> String {
        let pasteboard = NSPasteboard.general
        pasteboard.clearContents()
        return pasteboard.setString(text, forType: .string) ? "Copied" : "Copy failed"
    }

    private func field(_ title: String, _ placeholder: String, text: Binding<String>, height: CGFloat) -> some View {
        VStack(alignment: .leading, spacing: 7) {
            Text(title).font(.headline)
            ZStack(alignment: .topLeading) {
                TextEditor(text: text)
                    .font(.system(size: 14))
                    .scrollContentBackground(.hidden)
                    .padding(8)
                    .accessibilityLabel(title)
                    .accessibilityHint(placeholder)
                if text.wrappedValue.isEmpty {
                    Text(placeholder).foregroundStyle(.secondary)
                        .padding(.horizontal, 13).padding(.vertical, 9)
                        .allowsHitTesting(false).accessibilityHidden(true)
                }
            }
            .frame(minHeight: height)
            .background(Color(nsColor: .textBackgroundColor), in: RoundedRectangle(cornerRadius: 8))
            .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color(nsColor: .separatorColor)))
        }
    }

    var body: some View {
        VStack(spacing: 0) {
            HStack(spacing: 12) {
                Image(systemName: "square.and.pencil").font(.title).foregroundStyle(.tint)
                VStack(alignment: .leading, spacing: 3) {
                    Text("Engineering prompt").font(.title2.bold())
                    Text("Draft here. Review before copying.").foregroundStyle(.secondary)
                }
                Spacer()
                Picker("Target", selection: $bench.target) {
                    ForEach(["Unassigned", "Codex", "Claude Code", "Antigravity"], id: \.self) { Text($0) }
                }.frame(width: 188).help("A label only. No connection to another app.")
                Button("Skydive setup") {
                    setupMessage = ""
                    instructions = (try? Bench.skydiveInstructions()) ?? ""
                    showSetup = true
                }
            }.padding(20)
            Divider()
            HStack(alignment: .top, spacing: 22) {
                VStack(spacing: 15) {
                    field("Original request", "Paste your words or dictate here.", text: $bench.original, height: 96)
                    field("Confirmed context", "Add the part, revision, goal and constraints you know.", text: $bench.confirmed, height: 74)
                    field("Screen observations", "Unverified clues from a drawing, report or chat.", text: $bench.observations, height: 66)
                }
                VStack(alignment: .leading, spacing: 15) {
                    field("Proposed prompt", "Ask Skydive to write here, or add your own rewrite.", text: $bench.draft, height: 148)
                        .layoutPriority(1)
                    field("Open question", "Leave blank when the request is clear.", text: $bench.question, height: 54)
                        .frame(maxHeight: 98)
                    Label(bench.flags.isEmpty ? "Check meaning, numbers and scope." : bench.flags.joined(separator: " "),
                          systemImage: bench.flags.isEmpty ? "checklist" : "exclamationmark.triangle")
                        .foregroundStyle(bench.flags.isEmpty ? Color.secondary : Color.primary)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }.padding(20)
            Divider()
            HStack(spacing: 12) {
                if bench == Bench() {
                    Button("Try example") { bench = .example }
                } else {
                    Button("Clear") { showReset = true }
                }
                Text(feedback.isEmpty ? (bench.pending ?? "Only the proposed prompt will be copied.") : feedback)
                    .foregroundStyle(.secondary).font(.callout)
                Spacer()
                Toggle("I reviewed this", isOn: Binding(
                    get: { reviewed == bench && bench.pending == nil },
                    set: { reviewed = $0 ? bench : nil; feedback = "" }
                )).disabled(bench.pending != nil)
                Button("Copy prompt") {
                    if let text = bench.copyText(reviewed: reviewed) { feedback = copy(text) }
                }.buttonStyle(.borderedProminent).disabled(bench.copyText(reviewed: reviewed) == nil)
            }.padding(18)
        }
        .controlSize(.large)
        .frame(minWidth: 840, minHeight: 570)
        .background(Color(nsColor: .windowBackgroundColor))
        .onChange(of: bench) { _ in reviewed = nil; feedback = "" }
        .alert("Clear this draft?", isPresented: $showReset) {
            Button("Cancel", role: .cancel) {}
            Button("Clear", role: .destructive) { bench = Bench() }
        } message: { Text("All fields will be cleared. This app keeps no draft history.") }
        .sheet(isPresented: $showSetup) {
            VStack(alignment: .leading, spacing: 15) {
                Text("Use Skydive with Prompt Bench").font(.title2.bold())
                Text("In ChatGPT for Mac, append these rules to Skydive’s custom instructions. You can also give them for one session. Keep private windows out of view.")
                ScrollView {
                    Text(instructions.isEmpty ? "Instructions unavailable. See docs/SKYDIVE.md." : instructions)
                        .textSelection(.enabled).frame(maxWidth: .infinity, alignment: .leading)
                }.frame(height: 198).padding(12).background(Color(nsColor: .textBackgroundColor), in: RoundedRectangle(cornerRadius: 8))
                Text("Show this window and say “Bench draft. Review my original request. Ready.” Stop Skydive before you review and copy. These rules guide its behavior without limiting its Mac permissions.")
                HStack {
                    Button("Copy instructions") { setupMessage = copy(instructions) }.disabled(instructions.isEmpty)
                    Text(setupMessage).foregroundStyle(.secondary)
                    Spacer()
                    Button("Done") { showSetup = false }.keyboardShortcut(.cancelAction)
                }
            }.frame(width: 540).padding(24)
        }
    }
}
