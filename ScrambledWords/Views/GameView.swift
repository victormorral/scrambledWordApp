//
//  ContentView.swift
//  ScrambledWords
//

import SwiftUI

// MARK: - Datos separados del View
extension Question {
    static let all: [Question] = [
        Question(image: "orange", scrambledLetters: [
            Letter(id: 0, text: "E"), Letter(id: 1, text: "O"),
            Letter(id: 2, text: "N"), Letter(id: 3, text: "A"),
            Letter(id: 4, text: "R"), Letter(id: 5, text: "G")
        ], answer: "ORANGE"),
        Question(image: "banana", scrambledLetters: [
            Letter(id: 0, text: "A"), Letter(id: 1, text: "B"),
            Letter(id: 2, text: "A"), Letter(id: 3, text: "N"),
            Letter(id: 4, text: "N"), Letter(id: 5, text: "A")
        ], answer: "BANANA"),
        Question(image: "apple", scrambledLetters: [
            Letter(id: 0, text: "P"), Letter(id: 1, text: "A"),
            Letter(id: 2, text: "L"), Letter(id: 3, text: "P"),
            Letter(id: 4, text: "E")
        ], answer: "APPLE")
    ]
}

// MARK: - ContentView
struct GameView: View {

    @State private var score = 0
    @State private var guessedLetters: [Letter] = []
    @State private var showSuccess = false
    @State private var showFailure = false
    @State private var currentQuestionIndex = 0
    @State private var showFinalScore = false
    @State private var questions: [Question] = Question.all

    var currentQuestion: Question { questions[currentQuestionIndex] }

    var body: some View {
        GeometryReader { proxy in
            ZStack {
                Color.background.ignoresSafeArea()
                VStack {
                    CardView(proxy: proxy, question: currentQuestion, guessedLetters: guessedLetters) { letter in
                        removeLetter(letter)
                    }
                    Text("Score: \(score)")
                        .font(.system(size: 20))
                        .foregroundStyle(Color.white)
                        .padding(.top)
                    ScrambledLettersView(letters: currentQuestion.scrambledLetters) { index in
                        selectLetter(at: index)
                    }
                }
                if showSuccess { OverlayView(imageName: "tick") }
                if showFailure { OverlayView(imageName: "cross") }
            }
        }
        .sheet(isPresented: $showFinalScore) {
            questions = Question.generateQuestions()
            currentQuestionIndex = 0
            score = 0
        } content: {
            ScoreView(score: score, questionCount: questions.count)
        }

    }

    // MARK: - Lógica
    func selectLetter(at index: Int) {
        let letter = questions[currentQuestionIndex].scrambledLetters[index]
        guard !letter.text.isEmpty else { return }
        guessedLetters.append(letter)
        questions[currentQuestionIndex].scrambledLetters[index].text = ""
        if guessedLetters.count == currentQuestion.scrambledLetters.count {
            checkAnswer()
        }
    }

    func removeLetter(_ letter: Letter) {
        guard let index = guessedLetters.firstIndex(of: letter) else { return }
        guessedLetters.remove(at: index)
        questions[currentQuestionIndex].scrambledLetters[letter.id].text = letter.text
    }

    func checkAnswer() {
        let guessedAnswer = guessedLetters.map { $0.text }.joined()
        if guessedAnswer == currentQuestion.answer {
            score += 1
            showSuccess = true
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) { showSuccess = false
                if currentQuestionIndex == questions.count - 1 {
                    showFinalScore = true
                } else {
                    currentQuestionIndex += 1
                }
            }
            
        } else {
            showFailure = true
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) { showFailure = false
                if currentQuestionIndex == questions.count - 1 {
                    showFinalScore = true
                } else {
                    currentQuestionIndex += 1
                }
            }
        }
        guessedLetters.removeAll()
    }
}

// MARK: - Subvistas
struct CardView: View {
    let proxy: GeometryProxy
    let question: Question
    let guessedLetters: [Letter]
    let onRemove: (Letter) -> Void

    var body: some View {
        VStack {
            Spacer()
            Image(question.image)
                .resizable()
                .frame(width: 100, height: 100)
            Spacer()
            HStack {
                ForEach(guessedLetters) { letter in
                    VStack {
                        LetterView(letter: letter)
                            .onTapGesture { onRemove(letter) }
                        Rectangle()
                            .fill(Color.white)
                            .frame(width: 25, height: 2)
                    }
                }
            }
            .padding(.bottom, 20)
        }
        .frame(width: proxy.size.width * 0.9, height: proxy.size.width * 0.9)
        .overlay {
            RoundedRectangle(cornerRadius: 8)
                .stroke(Color.border, lineWidth: 2)
        }
    }
}

struct ScrambledLettersView: View {
    let letters: [Letter]
    let onSelect: (Int) -> Void

    var body: some View {
        HStack {
            ForEach(letters.indices, id: \.self) { index in
                LetterView(letter: letters[index])
                    .onTapGesture { onSelect(index) }
            }
        }
    }
}

struct OverlayView: View {
    let imageName: String

    var body: some View {
        Image(imageName)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color.black.opacity(0.3))
    }
}


#Preview {
    GameView()
}
