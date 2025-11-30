import SwiftUI

struct DashboardView: View {

    // app state (login / user info)
    @EnvironmentObject var appState: AppState

    // Balance from backend (matches BalanceResponse from backend)
    @State private var balanceResponse: Balance?
    @State private var isLoadingBalance = false
    @State private var balanceErrorMessage: String?

    // Dummy recent transaction data (you already have a Transaction type elsewhere)
    let transactions: [Transaction] = [
        Transaction(title: "Received from John", date: "Today, 2:45 PM", amountADA: 50, isIncoming: true),
        Transaction(title: "Sent to Jane", date: "Yesterday, 9:10 AM", amountADA: -120.75, isIncoming: false),
        Transaction(title: "Staking Rewards", date: "Oct 28, 5:00 PM", amountADA: 5.12, isIncoming: true)
    ]

    var body: some View {
        ZStack {
            // Background gradient
            LinearGradient(
                colors: [
                    Color(red: 110/255, green: 50/255, blue: 255/255),
                    Color(red: 155/255, green: 80/255, blue: 255/255)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 16) {
                // Header
                HStack(spacing: 12) {
                    Circle()
                        .fill(Color.white.opacity(0.3))
                        .frame(width: 52, height: 52)
                        .overlay(
                            Image(systemName: "person.crop.circle.fill")
                                .font(.system(size: 40))
                                .foregroundColor(.white.opacity(0.9))
                        )

                    VStack(alignment: .leading) {
                        Text("Welcome back,")
                            .foregroundColor(.white.opacity(0.7))
                            .font(.caption)

                        Text(appState.userName.isEmpty ? "User" : appState.userName)
                            .foregroundColor(.white)
                            .font(.headline)
                    }

                    Spacer()

                    Button {
                        // logout action (example)
                        appState.logout()
                    } label: {
                        Image(systemName: "power")
                            .font(.title3)
                            .foregroundColor(.white)
                            .padding(10)
                            .background(Color.white.opacity(0.08))
                            .clipShape(Circle())
                    }
                }
                .padding(.horizontal)
                .padding(.top, 20)

                // Balance card
                VStack(spacing: 8) {
                    if isLoadingBalance {
                        ProgressView()
                            .tint(.white)
                        Text("Fetching balance...")
                            .foregroundColor(.white.opacity(0.7))
                            .font(.caption)
                    } else if let resp = balanceResponse {
                        // Convert lovelace -> ADA
                        let ada = Double(resp.balance.lovelace) / 1_000_000.0

                        Text("\(ada, specifier: "%.6f") ADA")
                            .font(.system(size: 34, weight: .bold))
                            .foregroundColor(.white)

                        // Example USD conversion (fake)
                        Text("$\(ada * 1.2, specifier: "%.2f") USD")
                            .foregroundColor(.white.opacity(0.7))
                    } else if let err = balanceErrorMessage {
                        Text(err)
                            .foregroundColor(.white.opacity(0.8))
                            .font(.caption)
                    } else {
                        Text("No balance")
                            .foregroundColor(.white.opacity(0.7))
                    }
                }
                .padding(22)
                .frame(maxWidth: .infinity)
                .background(Color.black.opacity(0.25))
                .cornerRadius(18)
                .padding(.horizontal)

                // Action buttons
                HStack(spacing: 18) {
                    NavigationLink(destination: Text("Send Money (placeholder)")) {
                        actionButton(icon: "arrow.up", title: "Send")
                    }
                    NavigationLink(destination: Text("Receive (placeholder)")) {
                        actionButton(icon: "arrow.down", title: "Receive")
                    }
                    NavigationLink(destination: Text("History (placeholder)")) {
                        actionButton(icon: "clock", title: "History")
                    }
                    NavigationLink(destination: Text("Wallet (placeholder)")) {
                        actionButton(icon: "wallet.pass", title: "Wallet")
                    }
                }
                .padding(.horizontal)

                // Start Chat button (positioned under the actions)
                Button {
                    // Use navigation from parent if you prefer; placeholder opens ChatView if exists
                } label: {
                    HStack {
                        Image(systemName: "plus")
                            .font(.title3)
                        Text("Start Chat")
                            .font(.headline)
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .foregroundColor(.white)
                    .background(LinearGradient(colors: [Color.blue, Color.purple], startPoint: .leading, endPoint: .trailing))
                    .cornerRadius(30)
                }
                .padding(.horizontal)

                // AI assistant card
                HStack(spacing: 12) {
                    Circle()
                        .fill(Color.white.opacity(0.15))
                        .frame(width: 48, height: 48)
                        .overlay(
                            Image(systemName: "sparkles")
                                .font(.title3)
                                .foregroundColor(.white)
                        )

                    VStack(alignment: .leading, spacing: 4) {
                        Text("AI Assistant")
                            .foregroundColor(.white)
                            .font(.headline)
                        Text("Hi \(appState.userName.isEmpty ? "there" : appState.userName), how can I help?")
                            .foregroundColor(.white.opacity(0.7))
                            .font(.caption)
                    }

                    Spacer()
                }
                .padding()
                .background(Color.black.opacity(0.20))
                .cornerRadius(12)
                .padding(.horizontal)

                // Recent transactions
                HStack {
                    Text("Recent Transactions")
                        .foregroundColor(.white)
                        .font(.headline)
                    Spacer()
                }
                .padding(.horizontal, 16)
                .padding(.top, 8)

                VStack(spacing: 12) {
                    ForEach(transactions) { tx in
                        transactionRow(tx)
                    }
                }
                .padding(.horizontal, 16)

                Spacer(minLength: 30)
            }
        }
        .task {
            await loadBalance()
        }
    }

    // MARK: - Helpers

    @ViewBuilder
    private func actionButton(icon: String, title: String) -> some View {
        VStack(spacing: 8) {
            ZStack {
                Circle()
                    .fill(Color.white.opacity(0.10))
                    .frame(width: 55, height: 55)

                Image(systemName: icon)
                    .font(.title2)
                    .foregroundColor(.white) // <-- made the icons white as requested
            }

            Text(title)
                .foregroundColor(.white)
                .font(.caption)
        }
    }

    @ViewBuilder
    private func transactionRow(_ tx: Transaction) -> some View {
        HStack {
            ZStack {
                Circle()
                    .fill(tx.isIncoming ? Color.green.opacity(0.20) : Color.red.opacity(0.20))
                    .frame(width: 48, height: 48)

                Image(systemName: tx.isIncoming ? "arrow.down" : "arrow.up")
                    .foregroundColor(tx.isIncoming ? .green : .red)
            }

            VStack(alignment: .leading) {
                Text(tx.title)
                    .foregroundColor(.white)
                Text(tx.date)
                    .foregroundColor(.white.opacity(0.6))
                    .font(.caption)
            }

            Spacer()

            VStack(alignment: .trailing) {
                Text("\(tx.isIncoming ? "+" : "-")\(abs(tx.amountADA), specifier: "%.2f") ADA")
                    .foregroundColor(tx.isIncoming ? .green : .red)
                Text("$\((abs(tx.amountADA * 1.2)), specifier: "%.2f")")
                    .foregroundColor(.white.opacity(0.6))
                    .font(.caption)
            }
        }
        .padding()
        .background(Color.black.opacity(0.22))
        .cornerRadius(12)
    }

    // MARK: - Networking
    private func loadBalance() async {
        isLoadingBalance = true
        balanceErrorMessage = nil

        if let resp = await APIService.shared.getBalance() {
            balanceResponse = resp
        } else {
            balanceErrorMessage = "Failed to load balance"
            balanceResponse = nil
        }

        isLoadingBalance = false
    }
}
