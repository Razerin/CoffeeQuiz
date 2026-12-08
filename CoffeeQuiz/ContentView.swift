import SwiftUI

struct ContentView: View {
    @State private var started = false
    @State private var step = 0
    @State private var answers: [String: String] = [:]
    @State private var picked: String? = nil
    @State private var showResult = false
    @State private var result: (top: Coffee, runnerUp: Coffee)? = nil

    var body: some View {
        Group {
            if !started {
                StartView {
                    started = true
                }
            } else if showResult, let result {
                ResultView(top: result.top, runnerUp: result.runnerUp, answers: answers) {
                    step = 0
                    answers = [:]
                    picked = nil
                    self.result = nil
                    showResult = false
                }
            } else {
                QuizView(step: $step, answers: $answers, picked: $picked) {
                    let outcome = CoffeeData.recommend(answers: answers)
                    result = outcome
                    showResult = true
                }
            }
        }
        .onReceive(NotificationCenter.default.publisher(for: .goToStart)) { _ in
            reset()
        }
    }

    private func reset() {
        started = false
        step = 0
        answers = [:]
        picked = nil
        result = nil
        showResult = false
    }
}

// MARK: - Start screen

struct StartView: View {
    let onStart: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            VStack(alignment: .leading, spacing: 6) {
                Text("☕")
                    .font(.system(size: 48))
                Text("Find your coffee")
                    .font(.largeTitle.bold())
                Text("Answer a few questions about how you like your coffee, and we'll match you with the one that fits — out of 29 coffees from around the world.")
                    .font(.title3)
                    .foregroundStyle(.secondary)
            }
            VStack(alignment: .leading, spacing: 14) {
                Text("Here's how it works")
                    .font(.headline)
                HowItWorksRow(number: "1", text: "7 quick questions — roast, body, bitterness, brightness, how you take it, how you brew it, and regular or decaf.")
                HowItWorksRow(number: "2", text: "Tap the little ⓘ icons anywhere for a plain-English explanation of the coffee words.")
                HowItWorksRow(number: "3", text: "Get your match: tasting notes, why it fits you, and how to brew it — plus a runner-up to try next.")
            }
            Text("Takes about a minute. No account, no internet — everything runs on your Mac.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
            Spacer()
            Button("Start the quiz") {
                onStart()
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
        }
        .padding(24)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
    }
}

struct HowItWorksRow: View {
    let number: String
    let text: String

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Text(number)
                .font(.headline)
                .foregroundStyle(Color.accentColor)
                .frame(width: 28, height: 28)
                .background(Color.accentColor.opacity(0.15))
                .clipShape(Circle())
            Text(text)
                .font(.body)
        }
    }
}

// MARK: - Quiz step

struct QuizView: View {
    @Binding var step: Int
    @Binding var answers: [String: String]
    @Binding var picked: String?
    let onFinish: () -> Void

    private var question: Question { CoffeeData.questions[step] }
    private var isLast: Bool { step == CoffeeData.questions.count - 1 }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Text("Find your coffee")
                    .font(.largeTitle.bold())
                Spacer()
                Text("Question \(step + 1) of \(CoffeeData.questions.count)")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            ProgressView(value: Double(step), total: Double(CoffeeData.questions.count))
            HStack(alignment: .firstTextBaseline, spacing: 6) {
                Text(question.title)
                    .font(.title2.bold())
                if let info = question.info {
                    InfoButton(text: info)
                }
            }
            ForEach(question.options) { option in
                OptionRow(option: option, selected: picked == option.tag) {
                    picked = option.tag
                }
            }
            Spacer()
            HStack {
                Button("Back") {
                    if step > 0 {
                        step -= 1
                        picked = answers[CoffeeData.questions[step].key]
                    }
                }
                .disabled(step == 0)
                Spacer()
                Button(isLast ? "See my coffee" : "Next") {
                    guard let picked else { return }
                    answers[question.key] = picked
                    if isLast {
                        onFinish()
                    } else {
                        step += 1
                        self.picked = answers[CoffeeData.questions[step].key]
                    }
                }
                .buttonStyle(.borderedProminent)
                .disabled(picked == nil)
            }
        }
        .padding(24)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
    }
}

// MARK: - Option row

struct OptionRow: View {
    let option: QuizOption
    let selected: Bool
    let action: () -> Void

    var body: some View {
        HStack(spacing: 8) {
            HStack(alignment: .top, spacing: 12) {
                Image(systemName: selected ? "checkmark.circle.fill" : "circle")
                    .foregroundStyle(selected ? Color.accentColor : .secondary)
                    .font(.title3)
                    .padding(.top, 2)
                VStack(alignment: .leading, spacing: 2) {
                    Text(option.label)
                        .font(.headline)
                    if let detail = option.detail {
                        Text(detail)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                }
                Spacer()
            }
            .padding(12)
            .background(selected ? Color.accentColor.opacity(0.12) : Color(nsColor: .controlBackgroundColor))
            .clipShape(RoundedRectangle(cornerRadius: 10))
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(selected ? Color.accentColor : Color(nsColor: .separatorColor), lineWidth: selected ? 2 : 1)
            )
            .onTapGesture(perform: action)
            if let info = option.info {
                InfoButton(text: info)
            }
        }
    }
}

// MARK: - Brief explainer popover

struct InfoButton: View {
    let text: String
    @State private var show = false

    var body: some View {
        Button {
            show.toggle()
        } label: {
            Image(systemName: "info.circle")
                .foregroundStyle(.secondary)
        }
        .buttonStyle(.plain)
        .popover(isPresented: $show) {
            Text(text)
                .font(.callout)
                .padding()
                .frame(width: 280)
        }
    }
}

// MARK: - Result

struct Chip: View {
    let text: String
    init(_ text: String) { self.text = text }

    var body: some View {
        Text(text)
            .font(.caption.bold())
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(Color.accentColor.opacity(0.15))
            .clipShape(Capsule())
    }
}

struct ResultView: View {
    let top: Coffee
    let runnerUp: Coffee
    let answers: [String: String]
    let onRestart: () -> Void

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Your coffee")
                        .font(.largeTitle.bold())
                    Text("Based on your answers, start here:")
                        .foregroundStyle(.secondary)
                }
                VStack(alignment: .leading, spacing: 10) {
                    Text(top.name)
                        .font(.title.bold())
                    Text(top.origin)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    HStack {
                        Chip("\(roastName(top.roast)) roast")
                        Chip("\(bodyName(top.body)) body")
                        Chip(top.caffeine == "decaf" ? "Decaf" : "Regular")
                    }
                    Text("Tasting notes")
                        .font(.headline)
                        .padding(.top, 4)
                    HStack {
                        ForEach(top.notes, id: \.self) { Chip($0) }
                    }
                    Text(top.blurb)
                    Text("Brew it like this")
                        .font(.headline)
                        .padding(.top, 4)
                    Text(top.brewTip)
                }
                .padding(16)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color(nsColor: .controlBackgroundColor))
                .clipShape(RoundedRectangle(cornerRadius: 12))
                VStack(alignment: .leading, spacing: 6) {
                    Text("Why this one")
                        .font(.headline)
                    ForEach(whyLines(), id: \.self) { line in
                        Text("• \(line)")
                    }
                }
                HStack(spacing: 4) {
                    Text("Also try:")
                        .foregroundStyle(.secondary)
                    Text(runnerUp.name).bold()
                    Text("— \(runnerUp.origin)")
                        .foregroundStyle(.secondary)
                }
                .font(.subheadline)
                Button("Take the quiz again", action: onRestart)
                    .buttonStyle(.borderedProminent)
            }
            .padding(24)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    private func roastName(_ roast: Int) -> String {
        switch roast { case 1: return "Light"; case 3: return "Dark"; default: return "Medium" }
    }

    private func bodyName(_ body: Int) -> String {
        switch body { case 1: return "Light"; case 3: return "Full"; default: return "Medium" }
    }

    private func whyLines() -> [String] {
        var lines: [String] = []
        if let roast = answers["roast"] {
            let want = ["1": "light", "2": "medium", "3": "dark"][roast] ?? "medium"
            lines.append("You picked a \(want) roast, and this one is \(roastName(top.roast).lowercased()).")
        }
        if let body = answers["body"] {
            let want = ["1": "light", "2": "medium", "3": "full"][body] ?? "medium"
            lines.append("You wanted \(want) body, and this one is \(bodyName(top.body).lowercased()).")
        }
        if answers["style"] != "black" {
            lines.append("You take it with milk, and this one holds up to milk instead of disappearing into it.")
        } else {
            lines.append("You drink it black, and this one is good enough to stand on its own.")
        }
        if let brew = answers["brew"] {
            let brewLabel = ["espresso": "an espresso machine", "drip": "a drip machine", "pourover": "a pour over", "frenchpress": "a French press", "pods": "pods"][brew] ?? "your brewer"
            lines.append("It brews great in \(brewLabel).")
        }
        return lines
    }
}
