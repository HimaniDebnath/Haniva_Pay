import SwiftUI

struct TransactionRow: View {
    let transaction: Transaction

    var amountColor: Color {
        transaction.isIncoming ? .green : .red
    }

    var body: some View {
        HStack(spacing: 12) {

            // Icon
            Image(systemName: transaction.isIncoming ?
                  "arrow.down.left.circle.fill" :
                  "arrow.up.right.circle.fill")
                .foregroundColor(amountColor)
                .font(.system(size: 28))

            // Title + Date
            VStack(alignment: .leading, spacing: 4) {
                Text(transaction.title)
                    .font(.headline)

                Text(transaction.date)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            Spacer()

            // Amount
            Text("\(transaction.isIncoming ? "+" : "-")\(abs(transaction.amountADA), specifier: "%.2f") ADA")
                .font(.headline)
                .foregroundColor(amountColor)
        }
        .padding(.vertical, 8)
    }
}
