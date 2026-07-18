import SwiftUI

@main
struct MiniLunchboxRotationApp: App {
    private let config = PortfolioAppConfig(
        title: "Mini Lunchbox Rotation",
        shortDescription: "Rotate lunchbox ideas by meal, person, day, slot, status, notes, and export a local CSV list.",
        detailDescription: "Rotate lunchbox ideas by meal, person, day, slot, status, notes, and export a local CSV list.",
        category: "Lifestyle or Productivity",
        keywords: ["lunchbox ideas", "lunch rotation", "school lunch list", "meal rotation", "packed lunch planner", "kids lunch ideas", "local lunch list", "lunchbox planner"],
        accent: Color(hue: 0.772, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
