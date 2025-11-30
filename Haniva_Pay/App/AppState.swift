import SwiftUI

class AppState: ObservableObject {

    @Published var isLoggedIn: Bool = false
    @Published var userName: String = ""     // Used in DashboardView

    // MARK: - LOGIN
    func login(email: String, password: String) {
        // TODO: API call later
        self.userName = email.components(separatedBy: "@").first ?? "User"
        self.isLoggedIn = true
    }

    // MARK: - LOGOUT
    func logout() {
        self.isLoggedIn = false
        self.userName = ""
    }
}
