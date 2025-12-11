import SwiftUI

struct CategoriesView: View {
    @EnvironmentObject var store: NoteStore
    
    var body: some View {
        NavigationView {
            List(Category.allCases, id: \.self) { category in
                NavigationLink(destination: CategoryDetailView(category: category)) {
                    HStack(spacing: 16) {
                        Text(category.emoji)
                            .font(.title)
                        Text(category.rawValue)
                            .font(.title3)
                        Spacer()
                        Text("\(store.notes.filter { $0.category == category }.count)")
                            .foregroundColor(.secondary)
                    }
                }
            }
            .navigationTitle("Categories")
        }
    }
}

struct CategoryDetailView: View {
    @EnvironmentObject var store: NoteStore
    let category: Category
    
    var notesInCategory: [Note] {
        store.notes.filter { $0.category == category }.sorted { $0.date > $1.date }
    }
    
    var body: some View {
        List {
            ForEach(notesInCategory) { note in
                NavigationLink(destination: NoteDetailView(note: note)) {
                    NoteCardView(note: note)
                }
            }
        }
        .navigationTitle(category.rawValue)
    }
}

#Preview {
    CategoriesView()
}
