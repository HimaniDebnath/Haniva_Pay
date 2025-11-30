import Foundation

enum NetworkError: Error {
    case badURL
    case requestFailed(String)
    case decodeError
}

final class NetworkManager {

    static let shared = NetworkManager()
    private init() {}

    private var baseURL: URL { AppConfig.backendBaseURL }

    // MARK: - HEALTH CHECK
    func healthCheck(completion: @escaping (Result<Void, Error>) -> Void) {
        let url = baseURL.appendingPathComponent("health")
        var req = URLRequest(url: url)
        req.httpMethod = "GET"

        URLSession.shared.dataTask(with: req) { _, response, error in
            if let error = error {
                return completion(.failure(error))
            }

            if let http = response as? HTTPURLResponse, http.statusCode == 200 {
                completion(.success(()))
            } else {
                completion(.failure(NetworkError.requestFailed("Health failed")))
            }
        }.resume()
    }

    // MARK: - CREATE UNSIGNED TX
    func createUnsignedTx(
        toAddress: String,
        amountLovelace: Int,
        metadata: [String: Any]? = nil,
        completion: @escaping (Result<UnsignedTxResponse, Error>) -> Void
    ) {

        let url = baseURL.appendingPathComponent("create-unsigned-tx")
        var req = URLRequest(url: url)
        req.httpMethod = "POST"
        req.setValue("application/json", forHTTPHeaderField: "Content-Type")

        let body: [String: Any] = [
            "to_address": toAddress,
            "amount_lovelace": amountLovelace,
            "metadata": metadata ?? [:]
        ]

        do {
            req.httpBody = try JSONSerialization.data(withJSONObject: body)
        } catch {
            return completion(.failure(error))
        }

        URLSession.shared.dataTask(with: req) { data, _, error in

            if let error = error { return completion(.failure(error)) }
            guard let data else { return completion(.failure(NetworkError.decodeError)) }

            do {
                let decoded = try JSONDecoder().decode(UnsignedTxResponse.self, from: data)
                completion(.success(decoded))
            } catch {
                completion(.failure(NetworkError.decodeError))
            }

        }.resume()
    }

    // MARK: - SUBMIT SIGNED TX
    func submitSignedTx(
        signedTx: String,
        completion: @escaping (Result<SubmitTxResponse, Error>) -> Void
    ) {

        let url = baseURL.appendingPathComponent("submit-signed-tx")
        var req = URLRequest(url: url)
        req.httpMethod = "POST"
        req.setValue("application/json", forHTTPHeaderField: "Content-Type")

        let body: [String: Any] = ["signed_tx": signedTx]

        do {
            req.httpBody = try JSONSerialization.data(withJSONObject: body)
        } catch {
            return completion(.failure(error))
        }

        URLSession.shared.dataTask(with: req) { data, _, error in

            if let error = error { return completion(.failure(error)) }
            guard let data else { return completion(.failure(NetworkError.decodeError)) }

            do {
                let decoded = try JSONDecoder().decode(SubmitTxResponse.self, from: data)
                completion(.success(decoded))
            } catch {
                completion(.failure(NetworkError.decodeError))
            }

        }.resume()
    }
}
