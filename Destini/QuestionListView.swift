//
//  QuestionListView.swift
//  DSE History Exam Practice
//
//  View for displaying list of questions for a specific question type
//

import SwiftUI

struct QuestionListView: View {
    let paper: Int
    let questionType: QuestionType
    let questionBank = QuestionBank.shared
    
    var questions: [Question] {
        questionBank.getQuestions(for: paper)[questionType] ?? []
    }
    
    var body: some View {
        List {
            ForEach(Array(questions.enumerated()), id: \.element.id) { index, question in
                NavigationLink(destination: QuestionDetailView(question: question, questionNumber: index + 1)) {
                    QuestionRowView(question: question, questionNumber: index + 1)
                }
            }
        }
        .navigationTitle(questionType.rawValue)
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct QuestionRowView: View {
    let question: Question
    let questionNumber: Int
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text("題目 \(questionNumber)")
                    .font(.caption)
                    .fontWeight(.semibold)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(Color.blue.opacity(0.2))
                    .cornerRadius(5)
                
                Spacer()
                
                Text("\(question.marks) 分")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Text(question.title)
                .font(.headline)
                .lineLimit(2)
        }
        .padding(.vertical, 4)
    }
}

struct QuestionListView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            QuestionListView(paper: 1, questionType: .dataBased)
        }
    }
}
