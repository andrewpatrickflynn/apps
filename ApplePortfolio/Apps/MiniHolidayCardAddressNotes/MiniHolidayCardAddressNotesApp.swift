import SwiftUI

@main
struct MiniHolidayCardAddressNotesApp: App {
    private let config = PortfolioAppConfig(
        title: "Mini Holiday Card Address Notes",
        shortDescription: "Keep a simple local list of holiday card address notes by person, address, group, status, and notes.",
        detailDescription: "Keep a simple local list of holiday card address notes by person, address, group, status, and notes.",
        category: "Lifestyle or Productivity",
        keywords: ["holiday card addresses", "christmas card address list", "holiday card notes", "address notes", "card mailing list", "family card list", "local address list", "greeting card addresses"],
        accent: Color(hue: 0, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
