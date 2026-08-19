import Foundation

struct Question {
    let question: String
    let options: [String]
    let correctAnswer: Int
}

let questions = [
    Question(question: "What does CIA stand for in cybersecurity?",
             options: ["Confidentiality, Integrity, Availability", "Computer, Internet, Access", "Control, Information, Authentication", "Cybersecurity, Internet, Applications"], correctAnswer: 1),
    Question(question: "What is phishing?",
             options: ["A type of firewall", "A social engineering attack used to steal information", "A method of encrypting files", "A programming language"], correctAnswer: 2),
    Question(question: "Which password is the strongest?",
             options: ["password123", "mahin2007", "12345678", "T9!qL#7vP@2x"], correctAnswer: 4),
    Question(question: "What does MFA provide?",
             options: ["Multiple layers of authentication", "Faster internet", "Automatic file deletion", "A stronger Wi-Fi signal"], correctAnswer: 1),
    Question(question: "Which attack tries many passwords automatically?",
             options: ["Brute-force attack", "Phishing", "Shoulder surfing", "DDoS"], correctAnswer: 1),
    Question(question: "What is malware?",
             options: ["Malicious software", "A secure network", "A backup system", "An antivirus update"], correctAnswer: 1),
    Question(question: "What is a firewall mainly used for?",
             options: ["Editing images", "Filtering network traffic", "Creating passwords", "Increasing storage"], correctAnswer: 2),
    Question(question: "What does HTTPS help provide?",
             options: ["Encrypted communication between browser and website", "Unlimited internet speed", "More RAM", "Automatic antivirus installation"], correctAnswer: 1)
]

var score = 0

print("================================")
print("   CYBERSECURITY QUIZ APP 🔐")
print("================================")
print("Answer using 1, 2, 3, or 4.\n")

for (index, question) in questions.enumerated() {
    print("Question \(index + 1): \(question.question)")

    for (optionIndex, option) in question.options.enumerated() {
        print("\(optionIndex + 1). \(option)")
    }

    print("Your answer: ", terminator: "")

    guard let input = readLine(), let answer = Int(input) else {
        print("Invalid input. Question skipped.\n")
        continue
    }

    if answer == question.correctAnswer {
        print("Correct! ✅")
        score += 1
    } else {
        print("Wrong! ❌")
        print("Correct answer: \(question.correctAnswer)")
    }
    print()
}

let percentage = Double(score) / Double(questions.count) * 100

print("================================")
print("           RESULT")
print("================================")
print("Score: \(score)/\(questions.count)")
print("Percentage: \(String(format: "%.1f", percentage))%")

if percentage >= 80 {
    print("Excellent cybersecurity knowledge! 🛡️")
} else if percentage >= 50 {
    print("Good start! Keep learning. 🔐")
} else {
    print("Keep practicing cybersecurity basics. 💻")
}
print("================================")
