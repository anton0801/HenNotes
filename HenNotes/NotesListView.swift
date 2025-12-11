import SwiftUI

struct NotesListView: View {
    @EnvironmentObject var store: NoteStore
    @State private var showingNewNote = false
    @State private var searchText = ""
    
    var filteredNotes: [Note] {
        let sorted = store.notes.sorted { $0.date > $1.date }
        if searchText.isEmpty { return sorted }
        return sorted.filter {
            $0.title.lowercased().contains(searchText.lowercased()) ||
            $0.content.lowercased().contains(searchText.lowercased())
        }
    }
    
    var body: some View {
        NavigationView {
            List {
                ForEach(filteredNotes) { note in
                    NavigationLink(destination: NoteDetailView(note: note)) {
                        NoteCardView(note: note)
                    }
                }
                .onDelete(perform: store.delete)
            }
            .searchable(text: $searchText, prompt: "Search notes...")
            .navigationTitle("Notes")
            .toolbar {
                Button {
                    showingNewNote = true
                } label: {
                    Image(systemName: "plus")
                        .font(.title2)
                        .foregroundColor(Color(#colorLiteral(red: 1.00, green: 0.85, blue: 0.24, alpha: 1.00)))
                }
            }
            .sheet(isPresented: $showingNewNote) {
                NewNoteView()
            }
        }
    }
}

struct NoteDetailView: View {
    let note: Note
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text(note.title)
                    .font(.largeTitle).bold()
                
                HStack {
                    Text(note.category.emoji)
                        .font(.title)
                    Text(note.category.rawValue)
                    Spacer()
                    Text(note.date, style: .date)
                }
                .foregroundColor(.secondary)
                
                if let data = note.photoData, let uiImage = UIImage(data: data) {
                    Image(uiImage: uiImage)
                        .resizable()
                        .scaledToFit()
                        .cornerRadius(16)
                }
                
                Text(note.content)
                    .font(.body)
                    .padding(.top, 8)
                
                if !note.tags.isEmpty {
                    HStack {
                        ForEach(note.tags, id: \.self) { tag in
                            Text("#\(tag)")
                                .padding(.horizontal, 12)
                                .padding(.vertical, 6)
                                .background(Color.yellow.opacity(0.3))
                                .cornerRadius(12)
                        }
                    }
                    .padding(.top)
                }
            }
            .padding()
        }
        .navigationTitle("Note")
    }
}

#Preview {
    NotesListView()
}
