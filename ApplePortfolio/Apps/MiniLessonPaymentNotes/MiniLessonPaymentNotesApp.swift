import SwiftUI

@main
struct MiniLessonPaymentNotesApp: App {
    private let config = PortfolioAppConfig(
        title: "Mini Lesson Payment Notes",
        shortDescription: "Keep a simple local list of lesson payment notes by lesson, person, date, amount, status, and notes.",
        detailDescription: "Keep a simple local list of lesson payment notes by lesson, person, date, amount, status, and notes.",
        category: "Lifestyle or Productivity",
        keywords: ["lesson payment notes", "lesson fee tracker", "tutor payment notes", "music lesson payment", "kids lesson payments", "local payment notes", "lesson money list", "family lesson tracker"],
        accent: Color(hue: 0.583, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
