import SwiftUI

@main
struct TinyAfterSchoolPickupNotesApp: App {
    private let config = PortfolioAppConfig(
        title: "Tiny After-School Pickup Notes",
        shortDescription: "Track pickup notes by person, day, pickup person, pickup spot, status, notes, and export a local CSV list.",
        detailDescription: "Track pickup notes by person, day, pickup person, pickup spot, status, notes, and export a local CSV list.",
        category: "Lifestyle or Productivity",
        keywords: ["after school pickup", "pickup notes", "school pickup list", "caregiver notes", "parent checklist", "dismissal notes", "local pickup tracker", "family pickup plan"],
        accent: Color(hue: 0.936, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
