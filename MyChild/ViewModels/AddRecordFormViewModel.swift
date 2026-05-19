import Foundation

@MainActor
final class AddRecordFormViewModel: ObservableObject {
    @Published var selectedChildID: UUID?
    @Published var kind: RecordKind = .feeding
    @Published var feedingType: FeedingType = .food
    @Published var grams = ""
    @Published var foodText = ""
    @Published var duration = ""
    @Published var note = ""
    @Published var date = Date()
    @Published var sleepStart = Date()
    @Published var sleepEnd = Date()
    @Published var weight = ""
    @Published var height = ""
    @Published var eventTitle = ""
    @Published var eventText = ""
    @Published var didSave = false

    var sleepMinutes: Int {
        max(Int(sleepEnd.timeIntervalSince(sleepStart) / 60), 0)
    }

    var canSave: Bool {
        guard selectedChildID != nil else { return false }

        switch kind {
        case .feeding:
            if feedingType == .formula { return Double(grams) != nil }
            if feedingType == .food { return !foodText.isEmpty }
            return Int(duration) != nil
        case .sleep:
            return sleepEnd > sleepStart
        case .weight:
            return Int(weight) != nil
        case .height:
            return Int(height) != nil
        case .event:
            return !eventTitle.isEmpty && !eventText.isEmpty
        }
    }

    func selectDefaultChildIfNeeded(from children: [Child]) {
        selectedChildID = selectedChildID ?? children.first?.id
    }

    func makeRecord() -> ChildRecord? {
        guard let childID = selectedChildID else { return nil }

        let payload: RecordPayload
        let recordDate: Date

        switch kind {
        case .feeding:
            payload = .feeding(
                type: feedingType,
                grams: Double(grams),
                food: foodText.isEmpty ? nil : foodText,
                durationMinutes: Int(duration),
                note: note.isEmpty ? nil : note
            )
            recordDate = date
        case .sleep:
            payload = .sleep(start: sleepStart, end: sleepEnd)
            recordDate = sleepStart
        case .weight:
            payload = .weight(value: Int(weight) ?? 0)
            recordDate = date
        case .height:
            payload = .height(value: Int(height) ?? 0)
            recordDate = date
        case .event:
            payload = .event(title: eventTitle, text: eventText)
            recordDate = date
        }

        return ChildRecord(childID: childID, kind: kind, date: recordDate, payload: payload)
    }

    func clearFields() {
        grams = ""
        foodText = ""
        duration = ""
        note = ""
        weight = ""
        height = ""
        eventTitle = ""
        eventText = ""
    }
}
