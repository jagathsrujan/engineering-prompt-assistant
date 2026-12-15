// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "EngineeringPromptAssistant",
    platforms: [.macOS(.v13)],
    products: [
        .library(name: "PromptCore", targets: ["PromptCore"]),
        .executable(name: "PromptBench", targets: ["PromptBench"])
    ],
    targets: [
        .target(name: "PromptCore", resources: [.process("Resources")]),
        .executableTarget(name: "PromptBench", dependencies: ["PromptCore"]),
        .testTarget(name: "PromptCoreTests", dependencies: ["PromptCore"],
                    resources: [.process("Fixtures")])
    ]
)
