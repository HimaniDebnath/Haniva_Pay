//
//  NavigationManager.swift
//  Haniva_Pay
//
//  Created by Hirak Deb Nath on 30/11/25.
//

import Foundation
import SwiftUI

class NavigationManager: ObservableObject {
    @Published var showSendMoney = false
    @Published var showReceive = false
    @Published var showHistory = false
    @Published var showWallet = false
    @Published var showChat = false
}
