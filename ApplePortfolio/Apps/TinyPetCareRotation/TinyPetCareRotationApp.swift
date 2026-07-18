import SwiftUI

@main
struct TinyPetCareRotationApp: App {
    private let config = PortfolioAppConfig(
        title: "Tiny Pet Care Rotation",
        shortDescription: "Track everyday pet tasks by pet, person, due date, status, notes, and export a local CSV list.",
        detailDescription: "Track everyday pet tasks by pet, person, due date, status, notes, and export a local CSV list.",
        category: "Lifestyle or Productivity",
        keywords: ["pet chores", "pet care list", "dog walking schedule", "cat chores", "pet sitter checklist", "pet task rotation", "roommate pet chores", "family pet tasks", "local checklist"],
        accent: Color(hue: 0.306, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
