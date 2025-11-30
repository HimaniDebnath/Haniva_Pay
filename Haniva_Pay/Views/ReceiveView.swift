//
//  ReceiveView.swift
//  Haniva_Pay
//
//  Created by Hirak Deb Nath on 30/11/25.
//

import Foundation
import SwiftUI
import CoreImage.CIFilterBuiltins

struct ReceiveView: View {
    // Replace with your actual wallet address source
    let walletAddress: String = "addr_test1qp1234abcd"

    private let context = CIContext()
    private let filter = CIFilter.qrCodeGenerator()

    var body: some View {
        VStack(spacing: 20) {
            Text("Your Wallet Address")
                .font(.headline)

            Text(walletAddress)
                .font(.caption)
                .padding(12)
                .background(Color.gray.opacity(0.12))
                .cornerRadius(8)
                .textSelection(.enabled)

            Image(uiImage: generateQRCode(from: walletAddress))
                .interpolation(.none)
                .resizable()
                .scaledToFit()
                .frame(width: 200, height: 200)
                .padding()

            Spacer()
        }
        .padding()
        .navigationTitle("Receive")
    }

    private func generateQRCode(from string: String) -> UIImage {
        let data = Data(string.utf8)
        filter.setValue(data, forKey: "inputMessage")

        if let outputImage = filter.outputImage {
            // scale up for crisp QR
            let scaled = outputImage.transformed(by: CGAffineTransform(scaleX: 10, y: 10))
            if let cgimg = context.createCGImage(scaled, from: scaled.extent) {
                return UIImage(cgImage: cgimg)
            }
        }
        return UIImage()
    }
}
