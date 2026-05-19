import SwiftUI

struct HistoryRecordRow: View {
    let record: ChildRecord
    let childName: String

    var body: some View {
        HStack(alignment: .center) {
            Text(Formatters.time.string(from: record.date))
                .font(.subheadline.monospacedDigit())
                .foregroundStyle(.primary.opacity(0.84))

            Image(systemName: record.kind.icon)
                .font(.headline.weight(.semibold))
                .foregroundStyle(record.kind.color)
                .padding()
                .background(record.kind.color.opacity(0.16), in: RoundedRectangle(cornerRadius: 16, style: .continuous))

            VStack(alignment: .leading) {
                Text(title)
                    .font(.headline)
                    .lineLimit(1)
                Text(subtitle)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
            }

            Spacer()

            if let trailing {
                Text(trailing)
                    .font(.headline)
                    .foregroundStyle(.primary.opacity(0.86))
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
            }
        }
        .padding()
        .glassPanel()
    }

    private var title: String {
        switch record.payload {
        case .feeding(let type, _, _, _, _):
            return type == .food ? "Питание" : type.title
        case .sleep:
            return "Сон"
        case .weight:
            return "Вес"
        case .height:
            return "Рост"
        case .event(let title, _):
            return title
        }
    }

    private var subtitle: String {
        switch record.payload {
        case .feeding(_, _, let food, let duration, let note):
            return food ?? duration.map { Formatters.duration(minutes: $0) } ?? note ?? childName
        case .sleep(let start, let end):
            let minutes = max(Int(end.timeIntervalSince(start) / 60), 0)
            return Formatters.duration(minutes: minutes)
        case .weight:
            return childName
        case .height:
            return childName
        case .event(_, let text):
            return text
        }
    }

    private var trailing: String? {
        switch record.payload {
        case .feeding(_, let grams, _, _, _):
            return grams.map { "\($0.formatted()) г" }
        case .weight(let value):
            return "\(value.formatted()) кг"
        case .height(let value):
            return "\(value.formatted()) см"
        default:
            return nil
        }
    }
}
