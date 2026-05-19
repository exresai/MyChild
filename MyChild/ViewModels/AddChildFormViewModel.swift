import Foundation

@MainActor
final class AddChildFormViewModel: ObservableObject {
    @Published var fullName = ""
    @Published var birthDate = Date()
    @Published var includeBirthTime = false
    @Published var birthTime = Date()
    @Published var height = ""
    @Published var weight = ""
    @Published var avatarImageData: Data?

    var canSave: Bool {
        !fullName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    func makeChild() -> Child {
        Child(
            fullName: fullName.trimmingCharacters(in: .whitespacesAndNewlines),
            birthDate: birthDate,
            birthTime: includeBirthTime ? birthTime : nil,
            height: Int(height.trimmingCharacters(in: .whitespacesAndNewlines)),
            weight: Int(weight.trimmingCharacters(in: .whitespacesAndNewlines)),
            avatarImageData: avatarImageData,
        )
    }

    func setAvatarImageData(_ data: Data?) {
        avatarImageData = data
    }
}
