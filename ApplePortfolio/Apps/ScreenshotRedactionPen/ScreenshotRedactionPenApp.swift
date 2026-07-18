import SwiftUI

@main
struct ScreenshotRedactionPenApp: App {
    private let config = PortfolioAppConfig(
        title: "Screenshot Redaction Pen",
        shortDescription: "Redact screenshots locally before sharing them with clients, support, coworkers, or contractors.",
        detailDescription: "Redact screenshots locally before sharing them with clients, support, coworkers, or contractors.",
        category: "Productivity",
        keywords: ["screenshot redaction", "redact image", "black out screenshot", "privacy screenshot", "image redactor", "screenshot privacy", "local image redaction"],
        accent: Color(hue: 0.894, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
