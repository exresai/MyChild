import SwiftUI

struct RecordTypeSelector: View {
    @Binding var selection: RecordKind

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack {
                ForEach(RecordKind.allCases) { kind in
                    RecordTypeButton(kind: kind, isSelected: selection == kind) {
                        selection = kind
                    }
                }
            }
        }
    }
}

private struct RecordTypeButton: View {
    let kind: RecordKind
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack {
                Image(systemName: kind.icon)
                    .font(.title2.weight(.semibold))
                    .foregroundStyle(isSelected ? kind.color : .primary)
                    .padding()
                    .background(
                        isSelected ? kind.color.opacity(0.18) : Color.white.opacity(0.32),
                        in: RoundedRectangle(cornerRadius: 16, style: .continuous)
                    )

                Text(kind.title)
                    .font(.footnote.weight(.semibold))
                    .foregroundStyle(isSelected ? kind.color : .primary)
                    .lineLimit(1)
                    .minimumScaleFactor(0.82)
            }
            .padding()
            .frame(minWidth: 78)
            .background(isSelected ? kind.color.opacity(0.22) : Color.white.opacity(0.18), in: RoundedRectangle(cornerRadius: 20, style: .continuous))
            .overlay {
                RoundedRectangle(cornerRadius: 20, style: .continuous)
                    .stroke(isSelected ? kind.color.opacity(0.42) : .white.opacity(0.38))
            }
        }
        .buttonStyle(.plain)
    }
}
