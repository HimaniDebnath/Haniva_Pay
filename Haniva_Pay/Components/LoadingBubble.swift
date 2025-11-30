import SwiftUI

struct LoadingBubble: View {
    var body: some View {
        HStack {
            Spacer(minLength: 40)

            HStack(spacing: 8) {
                Circle()
                    .frame(width: 8, height: 8)
                    .opacity(0.3)
                    .animation(
                        .easeInOut(duration: 0.6).repeatForever().delay(0),
                        value: UUID()
                    )

                Circle()
                    .frame(width: 8, height: 8)
                    .opacity(0.3)
                    .animation(
                        .easeInOut(duration: 0.6).repeatForever().delay(0.2),
                        value: UUID()
                    )

                Circle()
                    .frame(width: 8, height: 8)
                    .opacity(0.3)
                    .animation(
                        .easeInOut(duration: 0.6).repeatForever().delay(0.4),
                        value: UUID()
                    )
            }
            .padding(12)
            .background(Color.gray.opacity(0.25))
            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))

            Spacer()
        }
        .padding(.horizontal)
        .padding(.vertical, 4)
    }
}
