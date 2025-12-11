import SwiftUI

struct StatsView: View {
    @EnvironmentObject var store: NoteStore
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    ForEach(Category.allCases, id: \.self) { cat in
                        let count = store.notes.filter { $0.category == cat }.count
                        HStack {
                            Text(cat.emoji)
                            Text(cat.rawValue)
                            Spacer()
                            Text("\(count)")
                                .font(.title2).bold()
                                .foregroundColor(cat.color)
                        }
                        .padding()
                        .background(Color.white.opacity(0.8))
                        .cornerRadius(16)
                        .padding(.horizontal)
                    }
                    
                    Text("Total notes: \(store.notes.count)")
                        .font(.title3).bold()
                        .padding()
                }
            }
            .navigationTitle("Statistics")
            .background(Color(#colorLiteral(red: 1.00, green: 0.97, blue: 0.88, alpha: 1.00)).ignoresSafeArea())
        }
    }
}

#Preview {
    StatsView()
}
