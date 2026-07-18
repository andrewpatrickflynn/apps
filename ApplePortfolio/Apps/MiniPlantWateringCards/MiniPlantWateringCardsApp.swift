import SwiftUI

@main
struct MiniPlantWateringCardsApp: App {
    private let config = PortfolioAppConfig(
        title: "Mini Plant Watering Cards",
        shortDescription: "Track plant watering cards by plant, room, cadence, last watered date, next due date, status, notes, and CSV export.",
        detailDescription: "Track plant watering cards by plant, room, cadence, last watered date, next due date, status, notes, and CSV export.",
        category: "Lifestyle or Productivity",
        keywords: ["plant watering", "houseplant tracker", "watering schedule", "plant list", "plant care list", "indoor plants", "apartment plants", "plant notes", "local plant tracker"],
        accent: Color(hue: 0.028, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
