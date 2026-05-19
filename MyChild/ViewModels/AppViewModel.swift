import Foundation

@MainActor
final class AppViewModel: ObservableObject {
    @Published private(set) var children: [Child] = []
    @Published private(set) var records: [ChildRecord] = []
    @Published var selectedChild: Child?
    @Published var errorMessage: String?

    private let store: LocalStoring

    init(store: LocalStoring = JSONLocalStore()) {
        self.store = store
        load()
    }

    func addChild(_ child: Child) {
        children.append(child)
        persist()
    }

    func addRecord(_ record: ChildRecord) {
        records.append(record)
        persist()
    }

    func records(for child: Child) -> [ChildRecord] {
        records
            .filter { $0.childID == child.id }
            .sorted { $0.date > $1.date }
    }

    func childName(for id: UUID) -> String {
        children.first { $0.id == id }?.displayName ?? "Ребенок"
    }

    private func load() {
        do {
            let state = try store.load()
            children = state.children
            records = state.records
        } catch {
            errorMessage = "Не удалось загрузить данные"
        }
    }

    private func persist() {
        do {
            try store.save(AppState(children: children, records: records))
        } catch {
            errorMessage = "Не удалось сохранить данные"
        }
    }
}
