//
//  QuestionTypeListView.swift
//  DSE History Exam Practice
//
//  View for displaying question types for a specific paper
//

import SwiftUI

struct QuestionTypeListView: View {
    let paper: Int
    let questionBank = QuestionBank.shared
    
    var body: some View {
        List {
            ForEach(questionBank.getQuestionTypes(for: paper), id: \.self) { type in
                NavigationLink(destination: QuestionListView(paper: paper, questionType: type)) {
                    QuestionTypeRowView(questionType: type)
                }
            }
        }
        .navigationTitle("Paper \(paper) 題型")
        .navigationBarTitleDisplayMode(.large)
    }
}

struct QuestionTypeRowView: View {
    let questionType: QuestionType
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(questionType.rawValue)
                .font(.headline)
            
            Text("3 條練習題")
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
        .padding(.vertical, 8)
    }
}

struct QuestionTypeListView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            QuestionTypeListView(paper: 1)
        }
    }
}
