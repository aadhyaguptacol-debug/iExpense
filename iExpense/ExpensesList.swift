import SwiftData
import SwiftUI

struct ExpensesList: View {
    @Environment(\.modelContext) var modelContext
    @Query var expenses: [ExpenseItem]

    init(type: String, sortOrder: [SortDescriptor<ExpenseItem>]) {
        _expenses = Query(
            filter: #Predicate<ExpenseItem> { item in
                type == "All" || item.type == type
            },
            sort: sortOrder
        )
    }

    var body: some View {
        List {
            ForEach(expenses) { item in
                HStack {
                    VStack(alignment: .leading) {
                        Text(item.name)
                            .font(.headline)

                        Text(item.type)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }

                    Spacer()

                    Text(item.amount, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
                        .fontWeight(item.amount >= 100 ? .bold : .regular)
                        .foregroundStyle(style(for: item.amount))
                }
            }
            .onDelete(perform: removeItems)
        }
    }

    func removeItems(at offsets: IndexSet) {
        for offset in offsets {
            let item = expenses[offset]
            modelContext.delete(item)
        }
    }

    func style(for amount: Double) -> Color {
        if amount < 10 {
            return .green
        } else if amount < 100 {
            return .primary
        } else {
            return .red
        }
    }
}
