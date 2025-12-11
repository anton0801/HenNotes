import SwiftUI
import PhotosUI

struct NewNoteView: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var store: NoteStore
    
    @State private var title = ""
    @State private var content = ""
    @State private var selectedCategory = Category.eggs
    @State private var tagsInput = ""
    @State private var isFavorite = false
    @State private var selectedImage: UIImage?
    @State private var showingImagePicker = false
    
    var body: some View {
        NavigationView {
            Form {
                Section("Title") {
                    TextField("e.g. Collected 32 eggs today", text: $title)
                }
                
                Section("Note") {
                    TextEditor(text: $content)
                        .frame(height: 220)
                }
                
                Section("Category") {
                    Picker("Category", selection: $selectedCategory) {
                        ForEach(Category.allCases, id: \.self) { cat in
                            HStack {
                                Text(cat.emoji)
                                Text(cat.rawValue)
                            }.tag(cat)
                        }
                    }
                    .pickerStyle(MenuPickerStyle())
                }
                
                Section("Tags (comma separated)") {
                    TextField("#record, #eggs", text: $tagsInput)
                }
                
                Toggle("Add to Favorites", isOn: $isFavorite)
                
                Section {
                    Button {
                        showingImagePicker = true
                    } label: {
                        Label("Add Photo", systemImage: "camera.fill")
                    }
                    
                    if let img = selectedImage {
                        Image(uiImage: img)
                            .resizable()
                            .scaledToFit()
                            .frame(height: 220)
                            .cornerRadius(12)
                    }
                }
            }
            .navigationTitle("New Note")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        let tags = tagsInput.split(separator: ",")
                            .map { $0.trimmingCharacters(in: .whitespaces).lowercased() }
                        let photoData = selectedImage?.jpegData(compressionQuality: 0.8)
                        
                        let newNote = Note(
                            title: title.isEmpty ? "Untitled" : title,
                            content: content,
                            category: selectedCategory,
                            tags: tags,
                            isFavorite: isFavorite,
                            photoData: photoData
                        )
                        store.addNote(newNote)
                        dismiss()
                    }
                    .disabled(title.isEmpty && content.isEmpty)
                }
            }
            .sheet(isPresented: $showingImagePicker) {
                ImagePicker(image: $selectedImage)
            }
        }
    }
}

#Preview {
    NewNoteView()
}

struct ImagePicker: UIViewControllerRepresentable {
    @Binding var image: UIImage?
    @Environment(\.dismiss) var dismiss
    
    func makeUIViewController(context: Context) -> PHPickerViewController {
        var config = PHPickerConfiguration()
        config.filter = .images
        let picker = PHPickerViewController(configuration: config)
        picker.delegate = context.coordinator
        return picker
    }
    
    func updateUIViewController(_ uiViewController: PHPickerViewController, context: Context) {}
    
    func makeCoordinator() -> Coordinator { Coordinator(self) }
    
    class Coordinator: NSObject, PHPickerViewControllerDelegate {
        let parent: ImagePicker
        init(_ parent: ImagePicker) { self.parent = parent }
        
        func picker(_ picker: PHPickerViewController, didFinishPicking results: [PHPickerResult]) {
            picker.dismiss(animated: true)
            guard let provider = results.first?.itemProvider else { return }
            if provider.canLoadObject(ofClass: UIImage.self) {
                provider.loadObject(ofClass: UIImage.self) { image, _ in
                    DispatchQueue.main.async {
                        self.parent.image = image as? UIImage
                    }
                }
            }
        }
    }
}
