import SwiftUI

struct MainTabView: View {
    
    @StateObject private var store = NoteStore()
    
    var body: some View {
        TabView {
            DashboardView().tabItem { Label("Home", systemImage: "house.fill") }
                .environmentObject(store)
            NotesListView().tabItem { Label("Notes", systemImage: "note.text") }
                .environmentObject(store)
            CategoriesView().tabItem { Label("Categories", systemImage: "tray.full.fill") }
                .environmentObject(store)
            StatsView().tabItem { Label("Stats", systemImage: "chart.pie.fill") }
                .environmentObject(store)
            SettingsView().tabItem { Label("Settings", systemImage: "gearshape.fill") }
                .environmentObject(store)
        }
        .accentColor(Color(#colorLiteral(red: 1.00, green: 0.85, blue: 0.24, alpha: 1.00))) // Egg yellow
    }
}

#Preview {
    MainTabView()
}
