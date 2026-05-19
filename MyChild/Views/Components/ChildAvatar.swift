import SwiftUI
import UIKit

struct ChildAvatar: View {
    let child: Child
    var size: CGFloat = 76

    var body: some View {
        Group {
            if let imageData = child.avatarImageData, let uiImage = UIImage(data: imageData) {
                Image(uiImage: uiImage)
                    .resizable()
                    .scaledToFill()
            } else {
                Circle()
                    .fill(.pink.gradient)
                    .overlay {
                        Text(String(child.displayName.prefix(1)))
                            .font(.largeTitle.bold())
                            .foregroundStyle(.white)
                    }
            }
        }
        .clipShape(Circle())
        .overlay {
            Circle().stroke(.white.opacity(0.65))
        }
        .frame(width: size, height: size)
        .aspectRatio(1, contentMode: .fit)
    }
}
