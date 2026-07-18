import SwiftUI

@main
struct QuickTextCaseKitApp: App {
    private let config = PortfolioAppConfig(
        title: "Quick Text Case Kit",
        shortDescription: "Clean and convert text locally without opening a browser tab.",
        detailDescription: "Quick Text Case Kit gives developers, admins, and content workers a fast local tool for everyday text cleanup. Paste text, convert case, create slugs, make camelCase, clean duplicate lines, copy the result, or export a TXT file.\n\nEverything runs locally. Quick Text Case Kit does not upload text, require an account, or sync to a cloud service.",
        category: "Developer tools / Productivity",
        keywords: ["case converter", "slugify", "camelCase", "text cleanup", "line cleanup", "developer tools", "local text"],
        accent: Color(hue: 0.972, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
