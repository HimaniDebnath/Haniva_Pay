import SwiftUI

struct TransactionHistoryView: View {
    @StateObject var vm = TransactionHistoryViewModel()

    var body: some View {
        List(vm.transactions) { trx in
            TransactionRow(transaction: trx)
        }
        .onAppear { vm.loadTransactions() }
        .navigationTitle("Transactions")
    }
}
