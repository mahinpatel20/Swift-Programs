import Foundation

struct Expense {
    let id: Int
    let title: String
    let amount: Double
    let category: String
}

var expenses: [Expense] = []
var nextID = 1

func showMenu() {
    print("""

    ===== Swift Expense Tracker =====
    1. Add Expense
    2. View Expenses
    3. Show Total Expense
    4. Show Category Summary
    5. Delete Expense
    6. Exit
    """)
}

func addExpense() {
    print("Enter expense title: ", terminator: "")
    guard let title = readLine(), !title.isEmpty else {
        print("Title cannot be empty.")
        return
    }

    print("Enter amount: ", terminator: "")
    guard let input = readLine(), let amount = Double(input), amount >= 0 else {
        print("Please enter a valid amount.")
        return
    }

    print("Enter category: ", terminator: "")
    guard let category = readLine(), !category.isEmpty else {
        print("Category cannot be empty.")
        return
    }

    expenses.append(Expense(id: nextID, title: title, amount: amount, category: category))
    nextID += 1
    print("Expense added successfully! ✅")
}

func viewExpenses() {
    if expenses.isEmpty {
        print("No expenses recorded.")
        return
    }

    print("\n--- All Expenses ---")
    for expense in expenses {
        print("\(expense.id). \(expense.title) - ₹\(String(format: "%.2f", expense.amount)) [\(expense.category)]")
    }
}

func showTotalExpense() {
    let total = expenses.reduce(0) { $0 + $1.amount }
    print("\nTotal Expense: ₹\(String(format: "%.2f", total))")
}

func showCategorySummary() {
    if expenses.isEmpty {
        print("No expenses recorded.")
        return
    }

    var summary: [String: Double] = [:]

    for expense in expenses {
        summary[expense.category, default: 0] += expense.amount
    }

    print("\n--- Category Summary ---")
    for (category, amount) in summary.sorted(by: { $0.key < $1.key }) {
        print("\(category): ₹\(String(format: "%.2f", amount))")
    }
}

func deleteExpense() {
    viewExpenses()
    guard !expenses.isEmpty else { return }

    print("Enter expense ID to delete: ", terminator: "")
    guard let input = readLine(), let id = Int(input) else {
        print("Invalid ID.")
        return
    }

    if let index = expenses.firstIndex(where: { $0.id == id }) {
        let deleted = expenses.remove(at: index)
        print("Deleted: \(deleted.title) 🗑️")
    } else {
        print("Expense not found.")
    }
}

var running = true

while running {
    showMenu()
    print("Choose an option: ", terminator: "")

    guard let choice = readLine() else { continue }

    switch choice {
    case "1": addExpense()
    case "2": viewExpenses()
    case "3": showTotalExpense()
    case "4": showCategorySummary()
    case "5": deleteExpense()
    case "6":
        print("Thanks for using Swift Expense Tracker! 👋")
        running = false
    default:
        print("Invalid option. Please try again.")
    }
}
