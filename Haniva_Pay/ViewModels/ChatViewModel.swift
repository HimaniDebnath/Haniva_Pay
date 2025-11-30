import Foundation

@MainActor
class ChatViewModel: ObservableObject {

    @Published var messages: [IntentResponse] = []
    @Published var userInput: String = ""
    @Published var isLoading: Bool = false

    private let api = APIService.shared

    func sendMessage() {

        let text = userInput.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !text.isEmpty else { return }

        // 1️⃣ Append user bubble
        let userBubble = IntentResponse(
            message: text,
            action: "user",
            amount: nil,
            to: nil
        )

        messages.append(userBubble)

        // reset UI state
        userInput = ""
        isLoading = true

        // 2️⃣ Send to backend (FastAPI → OpenAI)
        Task {
            let backendRes = await api.sendChatMessage(text)

            self.isLoading = false

            if let res = backendRes {
                // 3️⃣ Append assistant bubble from backend
                let assistantBubble = IntentResponse(
                    message: res.message,
                    action: res.action,
                    amount: res.amount,
                    to: res.to
                )
                self.messages.append(assistantBubble)
            } else {
                // 4️⃣ Backend error fallback
                let fallback = IntentResponse(
                    message: "⚠️ Server not responding.",
                    action: nil,
                    amount: nil,
                    to: nil
                )
                self.messages.append(fallback)
            }
        }
    }
}
