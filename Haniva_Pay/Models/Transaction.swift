//
//  Transaction.swift
//  Haniva_Pay
//
//  Created by Hirak Deb Nath on 30/11/25.
//

import Foundation
import Foundation

struct Transaction: Identifiable, Codable {
    var id: UUID = UUID()
    let title: String
    let date: String
    let amountADA: Double
    let isIncoming: Bool
}
