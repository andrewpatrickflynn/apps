import SwiftUI

@main
struct QrLabelSheetApp: App {
    private let config = PortfolioAppConfig(
        title: "QR Label Sheet",
        shortDescription: "Create printable local label sheets for sellers, inventory, support links, and small office workflows.",
        detailDescription: "Create printable local label sheets for sellers, inventory, support links, and small office workflows.",
        category: "Productivity",
        keywords: ["QR label sheet", "label sheet maker", "printable labels", "inventory labels", "product labels", "contact labels", "seller labels"],
        accent: Color(hue: 0.089, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
