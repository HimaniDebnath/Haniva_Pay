import Foundation

final class ProfileViewModel: ObservableObject {
    @Published var username: String = "Guest User"
    @Published var email: String = "guest@example.com"
    @Published var joinedDate: String = "2025-01-01"
    
    // You can fetch real user data later
    func loadUserProfile() {
        // Simulated data
        self.username = "Himani"
        self.email = "himani@example.com"
        self.joinedDate = "2024-11-15"
    }
}
