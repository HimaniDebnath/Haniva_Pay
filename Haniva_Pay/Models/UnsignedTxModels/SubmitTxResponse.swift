import Foundation

struct SubmitTxResponse: Codable {
    let txId: String

    enum CodingKeys: String, CodingKey {
        case txId = "txid"   // backend key
    }
}
