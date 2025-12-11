import Foundation
import SwiftUI

struct Note: Identifiable, Codable {
    var id = UUID()
    var title: String
    var content: String
    var category: Category
    var date = Date()
    var tags: [String] = []
    var isFavorite: Bool = false
    var photoData: Data?
}

enum Category: String, CaseIterable, Codable {
    case eggs = "Egg Production"
    case feed = "Feed & Nutrition"
    case health = "Bird Health"
    case finance = "Finance & Expenses"
    case free = "General Notes"
    
    var emoji: String {
        switch self {
        case .eggs: return "🥚"
        case .feed: return "🌾"
        case .health: return "🐥"
        case .finance: return "💰"
        case .free: return "📝"
        }
    }
    
    var color: Color {
        switch self {
        case .eggs: return Color(#colorLiteral(red: 1.00, green: 0.85, blue: 0.24, alpha: 1.00))    // #FFD93D
        case .feed: return Color(#colorLiteral(red: 0.29, green: 0.69, blue: 0.48, alpha: 1.00))   // #4ACFAC
        case .health: return Color(#colorLiteral(red: 1.00, green: 0.42, blue: 0.42, alpha: 1.00)) // #FF6B6B
        case .finance: return Color(#colorLiteral(red: 0.18, green: 0.55, blue: 0.84, alpha: 1.00))
        case .free: return .gray
        }
    }
}

// MARK: - Store
class NoteStore: ObservableObject {
    @Published var notes: [Note] = [] { didSet { save() } }
    
    init() { load() }
    
    private let key = "HenNotesSavedNotes"
    
    func save() {
        if let data = try? JSONEncoder().encode(notes) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }
    
    func load() {
        if let data = UserDefaults.standard.data(forKey: key),
           let decoded = try? JSONDecoder().decode([Note].self, from: data) {
            notes = decoded
        }
    }
    
    func addNote(_ note: Note) { notes.insert(note, at: 0) }
    func delete(at offsets: IndexSet) { notes.remove(atOffsets: offsets) }
}
