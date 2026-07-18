import SwiftUI

@main
struct MiniRoadTripSnackBoxApp: App {
    private let config = PortfolioAppConfig(
        title: "Mini Road Trip Snack Box",
        shortDescription: "Keep a simple local list of road trip snacks by snack, quantity, box, status, and notes.",
        detailDescription: "Keep a simple local list of road trip snacks by snack, quantity, box, status, and notes.",
        category: "Lifestyle or Productivity",
        keywords: ["road trip snacks", "snack box list", "travel snack organizer", "car snack list", "family road trip snacks", "snack packing list", "local snack checklist", "road trip food notes"],
        accent: Color(hue: 0.764, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
