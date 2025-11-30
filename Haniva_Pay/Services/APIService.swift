import Foundation

// MARK: - API Service (Singleton)
final class APIService {

    static let shared = APIService()
    private init() {}

    private let baseURL = "http://127.0.0.1:8000"

    // MARK: - =============================
    // MARK: 1️⃣ CHAT (Connect to OpenAI via FastAPI)
    // MARK: ==============================
    func sendChatMessage(_ message: String) async -> IntentResponse? {

        guard let url = URL(string: "\(baseURL)/intent") else {
            print("❌ Invalid URL")
            return nil
        }

        let body = ["message": message]
        let jsonBody = try? JSONSerialization.data(withJSONObject: body)

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.httpBody = jsonBody
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        do {
            let (data, _) = try await URLSession.shared.data(for: request)

            let decoded = try JSONDecoder().decode(IntentWrapper.self, from: data)
            return decoded.intent

        } catch {
            print("❌ Chat error:", error)
            return nil
        }
    }

    private struct IntentWrapper: Codable {
        let intent: IntentResponse
    }

    // MARK: - =============================
    // MARK: 2️⃣ BALANCE (Ada from Lovelace)
    // MARK: ==============================
    func getBalance() async -> Balance? {

        guard let url = URL(string: "\(baseURL)/balance") else {
            print("❌ Invalid URL")
            return nil
        }

        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            let decoded = try JSONDecoder().decode(Balance.self, from: data)
            return decoded

        } catch {
            print("❌ Balance error:", error)
            return nil
        }
    }

    // MARK: - =============================
    // MARK: 3️⃣ PAYMENT CONFIRMATION
    // MARK: ==============================
    func confirmPayment(amount: Double, to receiver: String) async -> Bool {

        guard let url = URL(string: "\(baseURL)/payment") else {
            print("❌ Invalid URL")
            return false
        }

        let lovelace = Int(amount * 1_000_000)

        let body: [String: Any] = [
            "amount_lovelace": lovelace,
            "to_address": receiver
        ]

        let json = try? JSONSerialization.data(withJSONObject: body)

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.httpBody = json
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        do {
            let (_, response) = try await URLSession.shared.data(for: request)

            if let http = response as? HTTPURLResponse {
                return http.statusCode == 200
            }

            return false

        } catch {
            print("❌ Payment error:", error)
            return false
        }
    }

    // MARK: - =============================
    // MARK: 4️⃣ TRANSACTION HISTORY
    // MARK: ==============================
    func getTransactions() async -> [Transaction]? {
        guard let url = URL(string: "\(baseURL)/transactions") else {
            print("❌ Invalid URL")
            return nil
        }

        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            return try JSONDecoder().decode([Transaction].self, from: data)

        } catch {
            print("❌ Transactions error:", error)
            return nil
        }
    }
}
