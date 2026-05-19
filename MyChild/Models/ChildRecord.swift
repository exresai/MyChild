import Foundation

struct ChildRecord: Identifiable, Codable, Equatable {
    let id: UUID
    var childID: UUID
    var kind: RecordKind
    var date: Date
    var payload: RecordPayload

    init(id: UUID = UUID(), childID: UUID, kind: RecordKind, date: Date, payload: RecordPayload) {
        self.id = id
        self.childID = childID
        self.kind = kind
        self.date = date
        self.payload = payload
    }
}

enum RecordKind: String, CaseIterable, Codable, Identifiable {
    case feeding
    case sleep
    case weight
    case height
    case event

    var id: String { rawValue }

    var title: String {
        switch self {
        case .feeding: "Питание"
        case .sleep: "Сон"
        case .weight: "Вес"
        case .height: "Рост"
        case .event: "Событие"
        }
    }

    var icon: String {
        switch self {
        case .feeding: "heart.fill"
        case .sleep: "moon.fill"
        case .weight: "scalemass.fill"
        case .height: "chart.bar.fill"
        case .event: "book.fill"
        }
    }
}

enum FeedingType: String, CaseIterable, Codable, Identifiable {
    case breast
    case formula
    case food

    var id: String { rawValue }

    var title: String {
        switch self {
        case .breast: "Грудное"
        case .formula: "Смесь"
        case .food: "Продукты"
        }
    }
}

enum RecordPayload: Codable, Equatable {
    case feeding(type: FeedingType, grams: Double?, food: String?, durationMinutes: Int?, note: String?)
    case sleep(start: Date, end: Date)
    case weight(value: Int)
    case height(value: Int)
    case event(title: String, text: String)
}
