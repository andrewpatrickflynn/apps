import SwiftUI

@main
struct MiniMovingBoxFinderApp: App {
    private let config = PortfolioAppConfig(
        title: "Mini Moving Box Finder",
        shortDescription: "Label moving boxes, search contents, track priority boxes, and export a local CSV list.",
        detailDescription: "Label moving boxes, search contents, track priority boxes, and export a local CSV list.",
        category: "Lifestyle or Productivity",
        keywords: ["moving boxes", "box inventory", "moving checklist", "storage boxes", "box labels", "moving organizer", "contents list", "household inventory", "packing list", "local inventory"],
        accent: Color(hue: 0.144, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
