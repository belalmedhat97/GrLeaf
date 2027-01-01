import SwiftUI

public enum HomeTab: Hashable {
    case home, explore, ai, favorites, profile
}

extension Pages.Screens {
    @MainActor public static func homeTabs<Home: View, Explore: View, AI: View, Favorites: View, Profile: View>(
        selection: Binding<HomeTab>,
        @ViewBuilder home: () -> Home,
        @ViewBuilder explore: () -> Explore,
        @ViewBuilder ai: () -> AI,
        @ViewBuilder favorites: () -> Favorites,
        @ViewBuilder profile: () -> Profile
    ) -> some View {
        TabView(selection: selection) {
            Tab("Home", systemImage: "house", value: .home) {
                home()
            }
            Tab("Explore", systemImage: "magnifyingglass", value: .explore) {
                explore()
            }
            Tab("AI", systemImage: "sparkles", value: .ai) {
                ai()
            }
            Tab("Favorites", systemImage: "heart", value: .favorites) {
                favorites()
            }
            Tab("Profile", systemImage: "person.fill", value: .profile) {
                profile()
            }
        }
        .tint(Tokens.Colors.Backgrounds.darkGreen)
    }
}
