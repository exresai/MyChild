import PhotosUI
import SwiftUI
import UIKit

struct AddChildView: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var viewModel: AppViewModel
    @StateObject private var form = AddChildFormViewModel()
    @State private var selectedPhoto: PhotosPickerItem?

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack {
                    Text("Новый ребенок")
                        .font(.title2.bold())

                    PhotosPicker(selection: $selectedPhoto, matching: .images) {
                        avatarPreview
                    }
                    .buttonStyle(.plain)
                    .onChange(of: selectedPhoto) { _, item in
                        Task {
                            let data = try? await item?.loadTransferable(type: Data.self)
                            await MainActor.run {
                                form.setAvatarImageData(data ?? form.avatarImageData)
                            }
                        }
                    }

                    VStack(alignment: .leading) {
                        GlassTextField(title: "ФИО", prompt: "Введите имя", text: $form.fullName)

                        GlassDatePicker(title: "Дата рождения", selection: $form.birthDate, displayedComponents: .date)

                        Toggle("Указать время рождения", isOn: $form.includeBirthTime)

                        if form.includeBirthTime {
                            GlassDatePicker(title: "Время рождения", selection: $form.birthTime, displayedComponents: .hourAndMinute)
                        }

                        GlassTextField(title: "Рост", prompt: "92 см", text: $form.height, keyboard: .decimalPad)
                        GlassTextField(title: "Вес", prompt: "13,2 кг", text: $form.weight, keyboard: .decimalPad)
                    }

                    PrimaryPinkButton(title: "Добавить ребенка", isDisabled: !form.canSave) {
                        save()
                    }
                }
                .padding()
                .glassPanel()
                .padding()
            }
            .screenBackground()
            .navigationTitle("Добавление")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "xmark")
                    }
                }
            }
        }
    }

    private func save() {
        viewModel.addChild(form.makeChild())
        dismiss()
    }

    @ViewBuilder
    private var avatarPreview: some View {
        if let imageData = form.avatarImageData, let uiImage = UIImage(data: imageData) {
            Image(uiImage: uiImage)
                .resizable()
                .scaledToFill()
                .frame(width: 132, height: 132)
                .clipShape(Circle())
                .overlay {
                    Circle().stroke(.white.opacity(0.72))
                }
        } else {
            VStack {
                Image(systemName: "camera.fill")
                    .font(.largeTitle.bold())
                    .foregroundStyle(.white)
                    .frame(width: 92, height: 92)
                    .background(.pink.gradient, in: Circle())

                Text("Добавить фото")
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.pink)
            }
        }
    }
}
