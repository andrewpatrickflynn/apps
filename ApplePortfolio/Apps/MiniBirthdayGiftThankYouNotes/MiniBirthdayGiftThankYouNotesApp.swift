import SwiftUI

@main
struct MiniBirthdayGiftThankYouNotesApp: App {
    private let config = PortfolioAppConfig(
        title: "Mini Birthday Gift Thank-You Notes",
        shortDescription: "Keep a simple local list of birthday gift thank-you notes by person, gift, giver, date, status, and notes.",
        detailDescription: "Keep a simple local list of birthday gift thank-you notes by person, gift, giver, date, status, and notes.",
        category: "Lifestyle or Productivity",
        keywords: ["birthday thank you notes", "birthday gift list", "gift thank you tracker", "kids thank you cards", "gift giver list", "thank-you note organizer", "birthday gift notes", "local thank you list"],
        accent: Color(hue: 0.361, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
