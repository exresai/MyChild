import SwiftUI

struct ChildPillView: View {
    let child: Child

    var body: some View {
        HStack {
            ChildAvatar(child: child)

            VStack(alignment: .leading) {
                Text(child.displayName)
                    .font(.title2.bold())
                    .foregroundStyle(.white)
                    .lineLimit(1)
                Text(Formatters.age(from: child.birthDate))
                    .font(.headline)
                    .foregroundStyle(.white.opacity(0.86))
                    .lineLimit(1)
            }

            Spacer()
        }
        .padding()
        .glassPanel()
    }
}
