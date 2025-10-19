import SwiftUI

struct RootView: View {
    var body: some View {
        TabView {
            NavigationStack {
                JobsView()
            }
            .tabItem {
                Label("Jobs", systemImage: "briefcase")
            }

            NavigationStack {
                FavoritesView()
            }
            .tabItem {
                Label("Favorites", systemImage: "star")
            }
        }
    }
}

struct RootView_Previews: PreviewProvider {
    static var previews: some View {
        RootView()
    }
}
