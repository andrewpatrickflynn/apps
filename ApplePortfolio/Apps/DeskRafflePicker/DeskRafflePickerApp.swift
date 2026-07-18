import SwiftUI

@main
struct DeskRafflePickerApp: App {
    private let config = PortfolioAppConfig(
        title: "Desk Raffle Picker",
        shortDescription: "Pick raffle, classroom, meeting, and giveaway winners locally.",
        detailDescription: "Pick raffle, classroom, meeting, and giveaway winners locally.",
        category: "Productivity",
        keywords: ["raffle picker", "random winner picker", "giveaway picker", "classroom picker", "meeting raffle", "office raffle", "random name picker"],
        accent: Color(hue: 0.936, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
