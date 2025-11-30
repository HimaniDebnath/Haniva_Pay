import Foundation

class TransactionHistoryViewModel: ObservableObject {

    @Published var transactions: [Transaction] = []
    private let api = APIService.shared   // FIXED

    func loadTransactions() {
        Task {
            if let trx = await api.getTransactions() {
                DispatchQueue.main.async {
                    self.transactions = trx
                }
            }
        }
    }
}
