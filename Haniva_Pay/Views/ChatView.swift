import SwiftUI

struct ChatView: View {

    @StateObject private var vm = ChatViewModel()

    var body: some View {
        VStack(spacing: 0) {

            // MARK: - Messages List
            ScrollView {
                LazyVStack(spacing: 12) {
                    ForEach(vm.messages) { msg in
                        messageBubble(msg)
                    }
                }
                .padding(.horizontal)
                .padding(.top, 10)
            }

            // MARK: - Input Bar
            inputBar
                .padding()
                .background(Color(.secondarySystemBackground))
        }
        .navigationTitle("Chat")
    }

    // MARK: - Message Bubble
    @ViewBuilder
    private func messageBubble(_ msg: IntentResponse) -> some View {

        let isUser = (msg.action == "user")

        HStack {
            if isUser { Spacer() }

            Text(msg.message ?? "...")   // <- backend or local message
                .font(.body)
                .foregroundColor(isUser ? .white : .black)
                .padding()
                .background(isUser ? Color.blue : Color.gray.opacity(0.2))
                .cornerRadius(16)
                .frame(maxWidth: UIScreen.main.bounds.width * 0.7,
                       alignment: isUser ? .trailing : .leading)

            if !isUser { Spacer() }
        }
    }

    // MARK: - Input Bar
    private var inputBar: some View {
        HStack {
            TextField("Message...", text: $vm.userInput)
                .textFieldStyle(RoundedBorderTextFieldStyle())

            Button {
                vm.sendMessage()
            } label: {
                Image(systemName: "paperplane.fill")
                    .font(.system(size: 22))
                    .foregroundColor(.blue)
            }
            .disabled(vm.userInput.isEmpty)
        }
    }
}

#Preview {
    NavigationView {
        ChatView()
    }
}
