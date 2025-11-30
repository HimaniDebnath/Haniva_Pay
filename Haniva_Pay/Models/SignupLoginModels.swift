//
//  SignupLoginModels.swift
//  Haniva_Pay
//
//  Created by Hirak Deb Nath on 30/11/25.
//

import Foundation
import Foundation

struct SignupRequest: Codable {
    let email: String
    let password: String
}

struct SignupResponse: Codable {
    let status: String
    let message: String
    let email: String
}

struct LoginRequest: Codable {
    let email: String
    let password: String
}

struct LoginResponse: Codable {
    let status: String
    let message: String
    let token: String?
    let user_id: String?
}
