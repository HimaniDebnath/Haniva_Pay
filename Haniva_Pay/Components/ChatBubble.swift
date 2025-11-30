import SwiftUI

struct ChatBubble: View {
    let message: String
    let isUser: Bool     // true = user message, false = bot message

    var body: some View {
        HStack {
            if isUser { Spacer(minLength: 40) }

            Text(message)
                .padding(12)
                .background(isUser ? Color.blue : Color.gray.opacity(0.25))
                .foregroundColor(isUser ? .white : .black)
                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                .frame(maxWidth: 260, alignment: isUser ? .trailing : .leading)
                .padding(isUser ? .leading : .trailing, 50)
                .padding(.vertical, 4)

            if !isUser { Spacer(minLength: 40) }
        }
        .animation(.easeInOut, value: message)
    }
}
