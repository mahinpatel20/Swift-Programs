import Foundation

struct Task {
    let id: Int
    var title: String
    var isCompleted: Bool
}

var tasks: [Task] = []
var nextID = 1

func showMenu() {
    print("""

    ===== SwiftTask =====
    1. Add Task
    2. View Tasks
    3. Complete Task
    4. Delete Task
    5. Exit
    """)
}

func addTask() {
    print("Enter task title: ", terminator: "")
    guard let title = readLine(), !title.isEmpty else {
        print("Task cannot be empty.")
        return
    }

    tasks.append(Task(id: nextID, title: title, isCompleted: false))
    print("Task added successfully! ✅")
    nextID += 1
}

func viewTasks() {
    if tasks.isEmpty {
        print("No tasks available.")
        return
    }

    print("\n--- Your Tasks ---")
    for task in tasks {
        let status = task.isCompleted ? "✅" : "⬜"
        print("\(task.id). \(status) \(task.title)")
    }
}

func completeTask() {
    viewTasks()
    guard !tasks.isEmpty else { return }

    print("Enter task ID to complete: ", terminator: "")
    guard let input = readLine(), let id = Int(input) else {
        print("Invalid ID.")
        return
    }

    if let index = tasks.firstIndex(where: { $0.id == id }) {
        tasks[index].isCompleted = true
        print("Task completed! 🎉")
    } else {
        print("Task not found.")
    }
}

func deleteTask() {
    viewTasks()
    guard !tasks.isEmpty else { return }

    print("Enter task ID to delete: ", terminator: "")
    guard let input = readLine(), let id = Int(input) else {
        print("Invalid ID.")
        return
    }

    if let index = tasks.firstIndex(where: { $0.id == id }) {
        let deletedTask = tasks.remove(at: index)
        print("Deleted: \(deletedTask.title) 🗑️")
    } else {
        print("Task not found.")
    }
}

var running = true

while running {
    showMenu()
    print("Choose an option: ", terminator: "")

    guard let choice = readLine() else {
        continue
    }

    switch choice {
    case "1":
        addTask()
    case "2":
        viewTasks()
    case "3":
        completeTask()
    case "4":
        deleteTask()
    case "5":
        print("Thanks for using SwiftTask! 👋")
        running = false
    default:
        print("Invalid option. Please try again.")
    }
}
