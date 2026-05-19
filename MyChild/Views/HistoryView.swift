import SwiftUI

struct HistoryView: View {
    @EnvironmentObject private var viewModel: AppViewModel

    private var groupedRecords: [(Date, [ChildRecord])] {
        let calendar = Calendar.current
        let groups = Dictionary(grouping: viewModel.records) { record in
            calendar.startOfDay(for: record.date)
        }

        return groups
            .map { ($0.key, $0.value.sorted { $0.date < $1.date }) }
            .sorted { $0.0 > $1.0 }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading) {
                    if groupedRecords.isEmpty {
                        ContentUnavailableView("История пуста", systemImage: "clock.badge.questionmark")
                            .padding()
                            .glassPanel()
                    } else {
                        ForEach(groupedRecords, id: \.0) { day, records in
                            Text(Formatters.day.string(from: day))
                                .font(.title3.bold())
                                .foregroundStyle(.white)

                            ForEach(records) { record in
                                HistoryRecordRow(record: record, childName: viewModel.childName(for: record.childID))
                            }
                        }
                    }
                }
                .padding()
            }
            .screenBackground()
            .navigationTitle("История")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}
