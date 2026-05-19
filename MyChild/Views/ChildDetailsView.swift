import SwiftUI

struct ChildDetailsView: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var viewModel: AppViewModel

    let child: Child

    private var childRecords: [ChildRecord] {
        viewModel.records(for: child)
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack {
                    ChildAvatar(child: child, size: 132)

                    Text(child.displayName)
                        .font(.largeTitle.bold())
                    Text(Formatters.age(from: child.birthDate))
                        .font(.headline)

                    LazyVGrid(columns: [GridItem(.adaptive(minimum: 140))]) {
                        StatTile(title: "Питание", value: "\(count(.feeding)) записей", icon: "flower.fill", color: .pink)
                        StatTile(title: "Сон", value: sleepTotal, icon: "moon.fill", color: .purple)
                        StatTile(title: "Рост", value: latestHeight, icon: "chart.bar.fill", color: .green)
                        StatTile(title: "Вес", value: latestWeight, icon: "scalemass.fill", color: .orange)
                        StatTile(title: "События", value: "\(count(.event)) записей", icon: "calendar.badge.heart", color: .pink)
                    }

                    VStack(alignment: .leading) {
                        Text("Последние записи")
                            .font(.title2.bold())

                        if childRecords.isEmpty {
                            Text("Записей пока нет")
                                .foregroundStyle(.secondary)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding()
                                .glassPanel()
                        } else {
                            ForEach(childRecords.prefix(5)) { record in
                                HistoryRecordRow(record: record, childName: child.displayName)
                            }
                        }
                    }
                }
                .padding()
            }
            .screenBackground()
            .navigationTitle("Карточка ребенка")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "chevron.left")
                    }
                }
            }
        }
    }

    private func count(_ kind: RecordKind) -> Int {
        childRecords.filter { $0.kind == kind }.count
    }

    private var sleepTotal: String {
        let minutes = childRecords.reduce(0) { result, record in
            guard case .sleep(let start, let end) = record.payload else { return result }
            return result + max(Int(end.timeIntervalSince(start) / 60), 0)
        }
        return Formatters.duration(minutes: minutes)
    }

    private var latestWeight: String {
        childRecords.compactMap { record -> Int? in
            guard case .weight(let value) = record.payload else { return nil }
            return value
        }.first.map { "\($0.formatted()) кг" } ?? child.weight.map { "\($0.formatted()) кг" } ?? "-"
    }

    private var latestHeight: String {
        childRecords.compactMap { record -> Int? in
            guard case .height(let value) = record.payload else { return nil }
            return value
        }.first.map { "\($0.formatted()) см" } ?? child.height.map { "\($0.formatted()) см" } ?? "-"
    }
}
