import SwiftUI
import Foundation

// MARK: - PaymentConfirmationView

struct PaymentConfirmationView: View {
    @StateObject private var vm: PaymentConfirmationViewModel

    init(amount: Double, recipientName: String, recipientAddress: String, memo: String? = nil) {
        _vm = StateObject(wrappedValue: PaymentConfirmationViewModel(
            amount: amount,
            recipientName: recipientName,
            recipientAddress: recipientAddress,
            memo: memo
        ))
    }

    var body: some View {
        VStack(spacing: 18) {
            header

            VStack(spacing: 12) {
                // Recipient
                HStack {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("To")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        Text(vm.recipientName)
                            .font(.headline)
                        Text(vm.recipientAddress)
                            .font(.caption2)
                            .foregroundColor(.secondary)
                            .lineLimit(1)
                            .truncationMode(.middle)
                    }
                    Spacer()
                }

                // Amount
                HStack {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Amount")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        Text(String(format: "%.6f ADA", vm.amount))
                            .font(.title2)
                            .fontWeight(.semibold)
                    }
                    Spacer()
                }

                // Memo
                if let memo = vm.memo, !memo.isEmpty {
                    HStack {
                        VStack(alignment: .leading, spacing: 6) {
                            Text("Memo")
                                .font(.caption)
                                .foregroundColor(.secondary)
                            Text(memo)
                                .font(.body)
                                .lineLimit(2)
                                .foregroundColor(.primary)
                        }
                        Spacer()
                    }
                }

                Divider()

                // Fee
                HStack {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Estimated Fee")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        Text(vm.estimatedFeeStr)
                            .font(.subheadline)
                    }
                    Spacer()
                }
            }
            .padding()
            .background(.ultraThinMaterial)
            .cornerRadius(12)
            .padding(.horizontal)

            Spacer()

            statusArea

            primaryButton
                .padding(.horizontal)
                .padding(.bottom, 18)
        }
        .navigationTitle("Confirm Payment")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear { vm.prepare() }
        // ALERT uses Identifiable ErrorWrapper
        .alert(item: $vm.error) { wrapper in
            Alert(title: Text("Error"), message: Text(wrapper.message), dismissButton: .default(Text("OK")))
        }
        // Success modal
        .fullScreenCover(isPresented: $vm.showSuccessModal) {
            SuccessView(txHash: vm.txHash ?? "")
        }
    }

    // MARK: - Subviews

    private var header: some View {
        HStack(spacing: 12) {
            Image(systemName: "paperplane.fill")
                .resizable()
                .frame(width: 44, height: 44)
                .padding(10)
                .background(Color(.secondarySystemBackground))
                .cornerRadius(12)

            VStack(alignment: .leading) {
                Text("Sending ADA")
                    .font(.headline)
                Text("Confirm and sign with your wallet")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            Spacer()
        }
        .padding(.horizontal)
    }

    private var statusArea: some View {
        VStack(spacing: 10) {
            switch vm.state {
            case .idle:
                Text("Ready to send").foregroundColor(.secondary)
            case .signing:
                busyRow("Preparing & signing transaction...")
            case .sending:
                busyRow("Sending to Cardano network...")
            case .verifying:
                busyRow("Verifying transaction...")
            case .completed:
                Text("Transaction complete")
                    .foregroundColor(.green)
            case .failed(let msg):
                Text(msg)
                    .foregroundColor(.red)
            }
        }
        .padding(.horizontal)
    }

    private func busyRow(_ text: String) -> some View {
        HStack {
            ProgressView()
            Text(text).foregroundColor(.secondary)
        }
    }

    private var primaryButton: some View {
        Button {
            vm.confirmAndSend()
        } label: {
            HStack {
                if vm.state.isBusy {
                    ProgressView()
                        .progressViewStyle(CircularProgressViewStyle(tint: .white))
                }
                Text(vm.primaryButtonTitle)
                    .fontWeight(.semibold)
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(vm.primaryButtonEnabled ? Color.blue : Color.gray.opacity(0.5))
            .foregroundColor(.white)
            .cornerRadius(12)
        }
        .disabled(!vm.primaryButtonEnabled)
    }
}

// MARK: - Success View

struct SuccessView: View {
    let txHash: String
    @Environment(\.dismiss) var dismiss
    @State private var animate = false

    var body: some View {
        VStack(spacing: 18) {
            Spacer()

            ZStack {
                Circle()
                    .stroke(lineWidth: 8)
                    .opacity(0.15)
                    .frame(width: 200, height: 200)

                Circle()
                    .trim(from: 0, to: animate ? 1 : 0)
                    .stroke(style: StrokeStyle(lineWidth: 8, lineCap: .round))
                    .rotationEffect(.degrees(-90))
                    .frame(width: 200, height: 200)
                    .animation(.spring(response: 0.7, dampingFraction: 0.7), value: animate)

                Image(systemName: "checkmark")
                    .font(.system(size: 64, weight: .bold))
                    .foregroundColor(.green)
                    .scaleEffect(animate ? 1 : 0.6)
                    .animation(.spring(), value: animate)
            }

            Text("Payment Sent")
                .font(.title)
                .fontWeight(.semibold)

            Text("Transaction Hash:")
                .font(.caption)
                .foregroundColor(.secondary)

            ScrollView(.horizontal, showsIndicators: false) {
                Text(txHash)
                    .font(.caption)
                    .padding(8)
                    .background(Color(.secondarySystemBackground))
                    .cornerRadius(8)
                    .contextMenu {
                        Button("Copy") { UIPasteboard.general.string = txHash }
                    }
            }
            .padding(.horizontal)

            Spacer()

            Button("Done") {
                dismiss()
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(12)
            .padding(.horizontal)
            .padding(.bottom)
        }
        .onAppear { animate = true }
    }
}

// MARK: - ViewModel

final class PaymentConfirmationViewModel: ObservableObject {

    enum State: Equatable {
        case idle
        case signing
        case sending
        case verifying
        case completed
        case failed(String)

        var isBusy: Bool {
            switch self {
            case .signing, .sending, .verifying: return true
            default: return false
            }
        }
    }

    // Public
    @Published var amount: Double
    @Published var recipientName: String
    @Published var recipientAddress: String
    @Published var memo: String?
    @Published var estimatedFeeStr: String = "—"

    @Published var state: State = .idle
    @Published var txHash: String?
    @Published var showSuccessModal: Bool = false

    // Error as Identifiable for alert(item:)
    @Published var error: ErrorWrapper? = nil

    init(amount: Double, recipientName: String, recipientAddress: String, memo: String?) {
        self.amount = amount
        self.recipientName = recipientName
        self.recipientAddress = recipientAddress
        self.memo = memo
    }

    var primaryButtonTitle: String {
        switch state {
        case .idle: return "Confirm & Sign"
        case .signing: return "Signing..."
        case .sending: return "Sending..."
        case .verifying: return "Verifying..."
        case .completed: return "Done"
        case .failed: return "Retry"
        }
    }

    var primaryButtonEnabled: Bool {
        switch state {
        case .idle, .failed(_): return true
        default: return false
        }
    }

    func prepare() {
        // placeholder fee calculation
        estimatedFeeStr = "0.174 ADA"
    }

    func confirmAndSend() {
        guard !state.isBusy else { return }
        state = .signing

        Task {
            // Simulate steps with delays, update state on main actor
            do {
                try await Task.sleep(nanoseconds: 600_000_000) // 0.6s
                await MainActor.run { self.state = .sending }

                try await Task.sleep(nanoseconds: 900_000_000) // 0.9s
                // Simulate response tx hash
                let fakeHash = UUID().uuidString.replacingOccurrences(of: "-", with: "")
                await MainActor.run {
                    self.txHash = fakeHash
                    self.state = .completed
                    self.showSuccessModal = true
                }
            } catch {
                await MainActor.run {
                    self.state = .failed(error.localizedDescription)
                    self.error = ErrorWrapper(message: error.localizedDescription)
                }
            }
        }
    }
}

// MARK: - Identifiable Error Wrapper

struct ErrorWrapper: Identifiable {
    let id = UUID()
    let message: String
}

// MARK: - Preview

struct PaymentConfirmationView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            PaymentConfirmationView(amount: 1.2345, recipientName: "Alice", recipientAddress: "addr_test1...", memo: "Lunch")
        }
    }
}
