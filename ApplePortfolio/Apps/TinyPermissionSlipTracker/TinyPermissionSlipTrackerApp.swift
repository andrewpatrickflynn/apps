import SwiftUI

@main
struct TinyPermissionSlipTrackerApp: App {
    private let config = PortfolioAppConfig(
        title: "Tiny Permission Slip Tracker",
        shortDescription: "Track permission slips by form, person, trip/event, due date, status, notes, and export a local CSV list.",
        detailDescription: "Track permission slips by form, person, trip/event, due date, status, notes, and export a local CSV list.",
        category: "Lifestyle or Productivity",
        keywords: ["permission slip tracker", "school forms", "field trip form", "parent checklist", "student forms", "school paperwork", "form tracker", "local permission slip list"],
        accent: Color(hue: 0.231, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
