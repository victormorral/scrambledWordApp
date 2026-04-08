//
//  QuestionModel.swift
//  ScrambledWords
//
//  Created by Victor Morral on 1/4/26.
//

import Foundation

struct Question {
    let image: String
    var scrambledLetters: [Letter]
    let answer: String

}
//MARK - GENERATES QUESTIONS
extension Question {
    
    static func generateQuestions() -> [Question] {
       
        return [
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
    
}
