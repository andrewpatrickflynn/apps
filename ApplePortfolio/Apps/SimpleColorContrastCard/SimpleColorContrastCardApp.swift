import SwiftUI

@main
struct SimpleColorContrastCardApp: App {
    private let config = PortfolioAppConfig(
        title: "Simple Color Contrast Card",
        shortDescription: "Check color contrast, save palette notes, and export local contrast cards.",
        detailDescription: "Check color contrast, save palette notes, and export local contrast cards.",
        category: "Developer tools or Productivity",
        keywords: ["color contrast", "WCAG contrast", "accessibility checker", "contrast ratio", "hex color", "palette checker", "web design tool", "UI design", "accessible colors", "color card"],
        accent: Color(hue: 0.764, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
