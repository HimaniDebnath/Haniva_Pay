//
//  ChatRequest.swift
//  Haniva_Pay
//
//  Created by Hirak Deb Nath on 30/11/25.
//

import Foundation
import Foundation

struct ChatRequest: Codable {
    let message: String
}

struct ChatResponse: Codable {
    let reply: String
}
