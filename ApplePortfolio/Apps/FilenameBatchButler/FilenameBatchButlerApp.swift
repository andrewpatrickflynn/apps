import SwiftUI

@main
struct FilenameBatchButlerApp: App {
    private let config = PortfolioAppConfig(
        title: "Filename Batch Butler",
        shortDescription: "Preview and safely rename batches of files with an undo CSV.",
        detailDescription: "Preview and safely rename batches of files with an undo CSV.",
        category: "Productivity",
        keywords: ["batch rename", "file renamer", "rename files", "filename cleaner", "product photo renamer", "sequence filenames", "bulk rename"],
        accent: Color(hue: 0.031, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
