//
//  SendMoneyView.swift
//  Haniva_Pay
//
//  Created by Hirak Deb Nath on 30/11/25.
//

import Foundation
import SwiftUI

struct SendMoneyView: View {

    @State private var receiver = ""
    @State private var amountText = ""
    @State private var isSending = false
    @Environment(\.dismiss) var dismiss

    var body: some View {
        Form {
            Section(header: Text("Recipient")) {
                TextField("Enter wallet address or name", text: $receiver)
                    .textInputAutocapitalization(.never)
                    .disableAutocorrection(true)
            }

            Section(header: Text("Amount (ADA)")) {
                TextField("0.00", text: $amountText)
                    .keyboardType(.decimalPad)
            }

            Section {
                Button {
                    Task {
                        isSending = true
                        // convert to Double
                        let amount = Double(amountText) ?? 0
                        // Call APIService (stub or real)
                        let success = await APIService.shared.confirmPayment(amount: amount, to: receiver)
                        isSending = false
                        if success {
                            // Optionally show a toast / alert
                            dismiss()
                        } else {
                            // Optionally show an error alert
                        }
                    }
                } label: {
                    HStack {
                        Spacer()
                        if isSending {
                            ProgressView()
                        } else {
                            Text("Send Payment")
                                .fontWeight(.semibold)
                        }
                        Spacer()
                    }
                }
                .disabled(receiver.isEmpty || Double(amountText) == nil || isSending)
            }
        }
        .navigationTitle("Send Money")
    }
}
