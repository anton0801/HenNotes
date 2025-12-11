import SwiftUI

@main
struct HenNotesApp: App {
    
    var body: some Scene {
        WindowGroup {
            MainTabView()
        }
    }
}


extension Color {
    static let paper = Color("PaperBackground")       // #FFF8E1
    static let eggYellow = Color("EggYellow")         // #FFD93D
    static let importantRed = Color("ImportantRed")   // #FF6B6B
    static let freshGreen = Color("FreshGreen")       // #4ACFAC
    static let darkBoard = Color("DarkBoard")         // тёмная тема #2D2D2D
}
