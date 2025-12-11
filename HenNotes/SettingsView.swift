import SwiftUI

struct SettingsView: View {
    @AppStorage("darkMode") private var darkMode = false
    
    var body: some View {
        NavigationView {
            Form {
                Section("Appearance") {
                    Toggle("Dark Mode (coming soon)", isOn: $darkMode)
                }
                
                Section("Reminders") {
                    Button("Daily reminder to add a note") { }
                }
                
                Section {
                    Text("HenNotes v1.0\nMade with ❤️ for chicken farmers")
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .frame(maxWidth: .infinity)
                }
            }
            .navigationTitle("Settings")
        }
    }
}

#Preview {
    SettingsView()
}
