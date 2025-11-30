import SwiftUI

struct SendView: View {

    @State private var toAddress: String = ""
    @State private var amountADA: String = ""
    @State private var unsignedTxHex: String = ""
    @State private var message: String = ""

    var body: some View {
        VStack(spacing: 20) {

            TextField("Receiver Address", text: $toAddress)
                .textFieldStyle(.roundedBorder)

            TextField("Amount (ADA)", text: $amountADA)
                .keyboardType(.decimalPad)
                .textFieldStyle(.roundedBorder)

            Button("Create Unsigned TX") {
                createUnsignedTx()
            }
            .buttonStyle(.borderedProminent)

            Button("Sign & Submit") {
                mockSignAndSubmit()
            }
            .buttonStyle(.borderedProminent)

            Text(message)
                .foregroundColor(.blue)
                .padding()

            Spacer()
        }
        .padding()
    }

    // MARK: - STEP 1: CREATE UNSIGNED TX
    private func createUnsignedTx() {

        // Convert ADA → double
        guard let adaValue = Double(amountADA) else {
            message = "Invalid amount"
            return
        }

        // Convert ADA → Lovelace
        let lovelace = Int(adaValue * 1_000_000)

        message = "Creating unsigned TX..."

        NetworkManager.shared.createUnsignedTx(
            toAddress: toAddress,
            amountLovelace: lovelace,
            metadata: nil
        ) { result in
            DispatchQueue.main.async {
                switch result {
                case .success(let resp):
                    // FIX: store unsigned hex
                    self.unsignedTxHex = resp.unsignedTx
                    self.message = "Unsigned TX created!"

                case .failure(let err):
                    self.message = "Error: \(err.localizedDescription)"
                }
            }
        }
    }

    // MARK: - STEP 2: SIGN + SUBMIT
    private func mockSignAndSubmit() {

        guard !unsignedTxHex.isEmpty else {
            message = "No unsigned TX available"
            return
        }

        message = "Signing & submitting..."

        // In real app, wallet signs automatically
        let fakeSignedTx = "signed_" + unsignedTxHex

        NetworkManager.shared.submitSignedTx(
            signedTx: fakeSignedTx
        ) { result in

            DispatchQueue.main.async {

                switch result {
                case .success(let resp):
                    self.message = "TX Submitted! ID: \(resp.txId)"

                case .failure(let err):
                    self.message = "Submit Error: \(err.localizedDescription)"
                }
            }
        }
    }
}
