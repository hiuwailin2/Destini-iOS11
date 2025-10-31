//
//  QuestionDetailView.swift
//  DSE History Exam Practice
//
//  View for displaying question details and answer input
//

import SwiftUI

struct QuestionDetailView: View {
    let question: Question
    let questionNumber: Int
    
    @State private var answer: String = ""
    @State private var showingSaveAlert = false
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                HStack {
                    VStack(alignment: .leading, spacing: 5) {
                        Text(question.type.rawValue)
                            .font(.caption)
                            .foregroundColor(.white)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(question.type.paper == 1 ? Color.blue : Color.green)
                            .cornerRadius(8)
                        
                        Text("題目 \(questionNumber)")
                            .font(.title2)
                            .fontWeight(.bold)
                    }
                    
                    Spacer()
                    
                    VStack(alignment: .trailing) {
                        Text("\(question.marks) 分")
                            .font(.title3)
                            .fontWeight(.semibold)
                            .foregroundColor(.orange)
                    }
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(12)
                
                VStack(alignment: .leading, spacing: 10) {
                    Text(question.title)
                        .font(.title3)
                        .fontWeight(.bold)
                    
                    if let source = question.source {
                        Text("資料來源：\(source)")
                            .font(.caption)
                            .foregroundColor(.secondary)
                            .italic()
                    }
                }
                .padding(.horizontal)
                
                Divider()
                    .padding(.horizontal)
                
                VStack(alignment: .leading, spacing: 15) {
                    Text("題目內容")
                        .font(.headline)
                        .padding(.horizontal)
                    
                    Text(question.content)
                        .font(.body)
                        .lineSpacing(8)
                        .padding()
                        .background(Color(.systemBackground))
                        .cornerRadius(12)
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                        )
                        .padding(.horizontal)
                }
                
                VStack(alignment: .leading, spacing: 15) {
                    HStack {
                        Text("我的答案")
                            .font(.headline)
                        
                        Spacer()
                        
                        if !answer.isEmpty {
                            Text("\(answer.count) 字")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                    .padding(.horizontal)
                    
                    ZStack(alignment: .topLeading) {
                        if answer.isEmpty {
                            Text("在此輸入你的答案...")
                                .foregroundColor(.gray)
                                .padding(.horizontal, 8)
                                .padding(.vertical, 12)
                        }
                        
                        TextEditor(text: $answer)
                            .frame(minHeight: 200)
                            .padding(4)
                            .background(Color(.systemBackground))
                            .cornerRadius(12)
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(Color.blue.opacity(0.5), lineWidth: 2)
                            )
                    }
                    .padding(.horizontal)
                    
                    HStack(spacing: 15) {
                        Button(action: {
                            answer = ""
                        }) {
                            Label("清除", systemImage: "trash")
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.red.opacity(0.1))
                                .foregroundColor(.red)
                                .cornerRadius(10)
                        }
                        
                        Button(action: {
                            showingSaveAlert = true
                        }) {
                            Label("儲存答案", systemImage: "square.and.arrow.down")
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.blue)
                                .foregroundColor(.white)
                                .cornerRadius(10)
                        }
                        .disabled(answer.isEmpty)
                    }
                    .padding(.horizontal)
                }
                .padding(.top, 10)
                
                Spacer(minLength: 30)
            }
            .padding(.vertical)
        }
        .navigationTitle("題目詳情")
        .navigationBarTitleDisplayMode(.inline)
        .alert("答案已儲存", isPresented: $showingSaveAlert) {
            Button("確定", role: .cancel) { }
        } message: {
            Text("你的答案已成功儲存")
        }
    }
}

struct QuestionDetailView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            QuestionDetailView(
                question: QuestionBank.shared.paper1Questions[.dataBased]![0],
                questionNumber: 1
            )
        }
    }
}
