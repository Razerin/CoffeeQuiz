import SwiftUI

extension Notification.Name {
    static let goToStart = Notification.Name("com.coffeequiz.goToStart")
}

@main
struct CoffeeQuizApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .frame(minWidth: 620, minHeight: 600)
        }
        .windowResizability(.contentSize)
        .commands {
            CommandMenu("Quiz") {
                Button("Back to Start") {
                    NotificationCenter.default.post(name: .goToStart, object: nil)
                }
                .keyboardShortcut("1", modifiers: [.command, .shift])
            }
        }
    }
}
