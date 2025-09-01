//
//  QuestionView.swift
//  GenerativeQuizApp
//
//  Created by Brad Leege on 8/31/25.
//

import SwiftUI

struct QuestionView: View {
    let question: Question
    
    @State private var selectedAnswer: String? = nil
    @State private var didAnswer: Bool = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading) {
                Text(question.text)
                    .font(.title)
                    .fontWeight(.semibold)
                    .padding(.vertical)
                
                VStack(spacing: 12) {
                    ForEach(question.choices, id: \.self) { choice in
                        
                        Button {
                            if !didAnswer {
                                selectedAnswer = choice
                                didAnswer = true
                            }

                        } label: {
                            if !didAnswer {
                                Text(choice)
                            } else {
                                HStack {
                                    if choice == question.answer {
                                        Text("✅")
                                    } else if selectedAnswer == choice {
                                        Text("❌")
                                    }
                                    
                                    Text(choice)
                                }
                            }
                        }
                        .disabled(didAnswer)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(
                            Color.blue.opacity(0.15)
                        )
                        .foregroundStyle(.blue)
                        .font(.title3)
                        .cornerRadius(12)

                    }
                }
                
                if didAnswer {
                    
                    VStack(alignment: .leading, spacing: 10) {
                        Text("The correct answer is \(question.answer)")
                        
                        Text(question.explanation)
                    }
                    .font(.title3)
                    .padding(.top)
                }
            }
            

        }
    }
    
}
/*
#Preview {
    QuestionView()
}
*/
