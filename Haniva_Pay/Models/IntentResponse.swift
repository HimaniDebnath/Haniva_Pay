import Foundation

struct IntentResponse: Identifiable, Codable {
    let id: UUID = UUID()          // UI ID, local only
    
    let message: String?           // <-- REQUIRED FOR CHAT
    let action: String?
    let amount: Double?
    let to: String?

    // Only decode keys that backend sends
    enum CodingKeys: String, CodingKey {
        case message, action, amount, to
    }
}
