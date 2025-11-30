//
//  Balance.swift
//  Haniva_Pay
//
//  Created by Hirak Deb Nath on 30/11/25.
//

import Foundation

// MARK: - Main Response
struct Balance: Codable {
    let ok: Bool
    let balance: InnerBalance
}

// MARK: - Inner Balance Object
struct InnerBalance: Codable {
    let lovelace: Int
}
