import SwiftData
import SwiftUI

struct ContentView: View {
    @State private var filterType = "All"
    @State private var sortOrder = [
        SortDescriptor(\ExpenseItem.name),
        SortDescriptor(\ExpenseItem.amount)
    ]

    let filterOptions = ["All", "Personal", "Business"]

    var body: some View {
        NavigationStack {
            ExpensesList(type: filterType, sortOrder: sortOrder)
                .navigationTitle("iExpense")
                .toolbar {
                    ToolbarItem(placement: .topBarLeading) {
                        Menu("Filter", systemImage: "line.3.horizontal.decrease.circle") {
                            Picker("Filter", selection: $filterType) {
                                ForEach(filterOptions, id: \.self) { option in
                                    Text(option)
                                }
                            }
                        }
                    }

                    ToolbarItemGroup(placement: .topBarTrailing) {
                        Menu("Sort", systemImage: "arrow.up.arrow.down") {
                            Picker("Sort", selection: $sortOrder) {
                                Text("Sort by Name")
                                    .tag([
                                        SortDescriptor(\ExpenseItem.name),
                                        SortDescriptor(\ExpenseItem.amount)
                                    ])

                                Text("Sort by Amount")
                                    .tag([
                                        SortDescriptor(\ExpenseItem.amount, order: .reverse),
                                        SortDescriptor(\ExpenseItem.name)
                                    ])
                            }
                        }

                        NavigationLink {
                            AddView()
                        } label: {
                            Label("Add Expense", systemImage: "plus")
                        }
                    }
                }
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: ExpenseItem.self, inMemory: true)
}
