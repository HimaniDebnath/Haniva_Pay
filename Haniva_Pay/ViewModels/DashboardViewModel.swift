import Foundation

class DashboardViewModel: ObservableObject {

    @Published var balance: Balance?
    private let api = APIService.shared   // FIXED

    func loadBalance() {
        Task {
            let bal = await api.getBalance()
            DispatchQueue.main.async {
                self.balance = bal
            }
        }
    }
}
