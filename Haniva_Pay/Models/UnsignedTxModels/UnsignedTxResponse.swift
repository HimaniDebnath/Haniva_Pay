import Foundation

struct UnsignedTxResponse: Codable {
    let unsignedTx: String   // FINAL property (camelCase)

    enum CodingKeys: String, CodingKey {
        case unsignedTx = "unsigned_tx"
    }
}
