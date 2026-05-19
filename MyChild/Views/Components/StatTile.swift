import SwiftUI

struct StatTile: View {
    let title: String
    let value: String
    let icon: String
    let color: Color

    var body: some View {
        HStack {
            Image(systemName: icon)
                .font(.headline.weight(.semibold))
                .foregroundStyle(color)
                .padding()
                .background(color.opacity(0.18), in: RoundedRectangle(cornerRadius: 16, style: .continuous))

            VStack(alignment: .leading) {
                Text(title)
                    .font(.headline)
                Text(value)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
            }

            Spacer()
        }
        .padding()
        .glassPanel()
    }
}
