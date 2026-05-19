import Foundation

struct Child: Identifiable, Codable, Equatable {
    let id: UUID
    var fullName: String
    var birthDate: Date
    var birthTime: Date?
    var height: Int?
    var weight: Int?
    var avatarImageData: Data?

    init(
        id: UUID = UUID(),
        fullName: String,
        birthDate: Date,
        birthTime: Date? = nil,
        height: Int? = nil,
        weight: Int? = nil,
        avatarImageData: Data? = nil,
    ) {
        self.id = id
        self.fullName = fullName
        self.birthDate = birthDate
        self.birthTime = birthTime
        self.height = height
        self.weight = weight
        self.avatarImageData = avatarImageData
    }

    var displayName: String {
        fullName.split(separator: " ").first.map(String.init) ?? fullName
    }
}
