import Foundation

class PaymentViewModel: ObservableObject {

    @Published var isSending = false
    private let api = APIService.shared   // FIXED

    func sendPayment(amount: Double, receiver: String, completion: @escaping (Bool) -> Void) {
        isSending = true

        Task {
            let ok = await api.confirmPayment(amount: amount, to: receiver)
            DispatchQueue.main.async {
                self.isSending = false
                completion(ok)
            }
        }
    }
}
