import SwiftUI

@main
struct DailyLogicPacksApp: App {
    private let config = PortfolioAppConfig(
        title: "Daily Logic Packs",
        shortDescription: "Clear today's logic board, build a streak, and play offline practice packs.",
        detailDescription: "Daily Logic Packs is a compact offline puzzle game. Each move flips the tile you choose plus its four neighbors. Clear the board, keep your streak alive, and practice with extra boards whenever you want.\n\nPlay Daily Logic Packs for:\n\n- A fresh deterministic daily puzzle.\n- Fast offline sessions.\n- Simple rules with satisfying logic.\n- No ads or account setup in v1.",
        category: "Games / Puzzle",
        keywords: ["logic puzzle", "daily puzzle", "offline puzzle", "brain game", "tile puzzle", "lights puzzle", "puzzle streak"],
        accent: Color(hue: 0.714, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
