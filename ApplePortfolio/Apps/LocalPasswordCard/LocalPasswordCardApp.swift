import SwiftUI

@main
struct LocalPasswordCardApp: App {
    private let config = PortfolioAppConfig(
        title: "Local Password Card",
        shortDescription: "Create printable offline account recovery and hint cards without using a cloud account.",
        detailDescription: "Create printable offline account recovery and hint cards without using a cloud account.",
        category: "Productivity",
        keywords: ["password card", "recovery card", "password hint", "printable password sheet", "offline password organizer", "account recovery", "family password hints"],
        accent: Color(hue: 0.728, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
