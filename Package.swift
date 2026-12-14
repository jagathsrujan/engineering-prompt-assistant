// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "EngineeringPromptAssistant",
    platforms: [.macOS(.v13)],
    products: [.library(name: "PromptCore", targets: ["PromptCore"])],
    targets: [
        .target(name: "PromptCore", resources: [.process("Resources")]),
        .testTarget(name: "PromptCoreTests", dependencies: ["PromptCore"],
                    resources: [.process("Fixtures")])
    ]
)
