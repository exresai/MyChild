import Foundation

struct AppState: Codable {
    var children: [Child]
    var records: [ChildRecord]

    static let empty = AppState(children: [], records: [])
}

protocol LocalStoring {
    func load() throws -> AppState
    func save(_ state: AppState) throws
}

final class JSONLocalStore: LocalStoring {
    private let fileURL: URL
    private let encoder = JSONEncoder()
    private let decoder = JSONDecoder()

    init(fileManager: FileManager = .default) {
        let directory = fileManager.urls(for: .documentDirectory, in: .userDomainMask).first
        self.fileURL = (directory ?? URL(fileURLWithPath: NSTemporaryDirectory()))
            .appendingPathComponent("my-child-state.json")
        encoder.dateEncodingStrategy = .iso8601
        decoder.dateDecodingStrategy = .iso8601
    }

    func load() throws -> AppState {
        guard FileManager.default.fileExists(atPath: fileURL.path) else {
            return .empty
        }

        let data = try Data(contentsOf: fileURL)
        return try decoder.decode(AppState.self, from: data)
    }

    func save(_ state: AppState) throws {
        let data = try encoder.encode(state)
        try data.write(to: fileURL, options: [.atomic])
    }
}
