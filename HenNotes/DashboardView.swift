import SwiftUI

struct DashboardView: View {
    @EnvironmentObject var store: NoteStore
    @State private var showingNewNote = false
    
    private let dailyTips = [
        "Store eggs pointed end down for longer freshness!",
        "Hens lay best with 14–16 hours of light per day.",
        "Add crushed oyster shells as a calcium supplement.",
        "Check bedding every 2–3 days to keep it dry."
    ]
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 28) {
                    // Greeting
                    HStack {
                        Text("🐔")
                            .font(.system(size: 70))
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Hello, Farmer!")
                                .font(.largeTitle).bold()
                            Text("Today is \(Date(), formatter: dateFormatter)")
                                .foregroundColor(.secondary)
                        }
                        Spacer()
                    }
                    .padding()
                    
                    // Big Add Button – Yellow Egg
                    Button { showingNewNote = true } label: {
                        ZStack {
                            Circle()
                                .fill(Color(#colorLiteral(red: 1.00, green: 0.85, blue: 0.24, alpha: 1.00)))
                                .frame(width: 110, height: 110)
                                .shadow(color: .black.opacity(0.2), radius: 10, x: 0, y: 6)
                            Image(systemName: "plus")
                                .font(.system(size: 56, weight: .bold))
                                .foregroundColor(.white)
                        }
                    }
                    .buttonStyle(PlainButtonStyle())
                    
                    // Tip of the Day
                    VStack(alignment: .leading, spacing: 8) {
                        Label("Tip of the Day", systemImage: "lightbulb.fill")
                            .font(.headline)
                            .foregroundColor(.yellow)
                        Text(dailyTips.randomElement()!)
                            .padding()
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color.white.opacity(0.85))
                            .cornerRadius(16)
                            .shadow(radius: 4)
                    }
                    .padding(.horizontal)
                    
                    // Recent Notes
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Recent Notes")
                            .font(.title2).bold()
                            .padding(.horizontal)
                        
                        ForEach(store.notes.prefix(4)) { note in
                            NoteCardView(note: note)
                                .transition(.move(edge: .top))
                        }
                    }
                }
                .padding(.vertical)
            }
            .background(Color(#colorLiteral(red: 1.00, green: 0.97, blue: 0.88, alpha: 1.00)).ignoresSafeArea()) // #FFF8E1
            .navigationTitle("HenNotes")
            .navigationBarTitleDisplayMode(.inline)
            .sheet(isPresented: $showingNewNote) {
                NewNoteView()
            }
        }
    }
    
    private let dateFormatter: DateFormatter = {
        let f = DateFormatter()
        f.dateStyle = .long
        return f
    }()
}

struct NoteCardView: View {
    let note: Note
    
    var body: some View {
        HStack(spacing: 12) {
            Text(note.category.emoji)
                .font(.title2)
            
            VStack(alignment: .leading, spacing: 6) {
                HStack {
                    Text(note.title)
                        .font(.headline)
                        .lineLimit(1)
                    if note.isFavorite {
                        Image(systemName: "star.fill")
                            .foregroundColor(.yellow)
                    }
                }
                Text(note.content)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .lineLimit(2)
                Text(note.date, style: .relative)
                    .font(.caption2)
                    .foregroundColor(.secondary)
            }
            Spacer()
        }
        .padding()
        .background(Color.white.opacity(0.9))
        .cornerRadius(16)
        .shadow(radius: 3)
        .padding(.horizontal)
    }
}

#Preview {
    DashboardView()
}
