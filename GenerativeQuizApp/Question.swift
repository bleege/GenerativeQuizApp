//
//  Question.swift
//  GenerativeQuizApp
//
//  Created by Brad Leege on 8/31/25.
//

import Foundation
import FoundationModels

@Generable
struct Question {
    @Guide(description: "The quiz question")
    let text: String
    @Guide(.count(4))
    let choices: [String]
    let answer: String
    @Guide(description: "A brief explanation of why the answer is correct.")
    let explanation: String
}
