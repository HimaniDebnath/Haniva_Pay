//
//  WalletView..swift
//  Haniva_Pay
//
//  Created by Hirak Deb Nath on 30/11/25.
//

import Foundation
import SwiftUI

struct WalletView: View {
    var body: some View {
        VStack(spacing: 16) {
            Text("Wallet Summary")
                .font(.title2)
                .fontWeight(.semibold)

            Text("Balance details and coins will appear here.")
                .font(.body)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)

            Spacer()
        }
        .padding()
        .navigationTitle("Wallet")
    }
}
