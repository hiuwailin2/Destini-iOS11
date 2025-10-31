//
//  PaperSelectionView.swift
//  DSE History Exam Practice
//
//  View for selecting between Paper 1 and Paper 2
//

import SwiftUI

struct PaperSelectionView: View {
    var body: some View {
        VStack(spacing: 30) {
            Text("DSE 歷史科考試練習")
                .font(.largeTitle)
                .fontWeight(.bold)
                .multilineTextAlignment(.center)
                .padding(.top, 50)
            
            Text("選擇試卷")
                .font(.title2)
                .foregroundColor(.secondary)
            
            VStack(spacing: 20) {
                NavigationLink(destination: QuestionTypeListView(paper: 1)) {
                    PaperCardView(
                        title: "Paper 1",
                        subtitle: "卷一",
                        description: "資料題、比較題、因果關係題",
                        color: .blue
                    )
                }
                
                NavigationLink(destination: QuestionTypeListView(paper: 2)) {
                    PaperCardView(
                        title: "Paper 2",
                        subtitle: "卷二",
                        description: "論述題、資料回應題",
                        color: .green
                    )
                }
            }
            .padding(.horizontal)
            
            Spacer()
        }
        .navigationTitle("DSE 歷史")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct PaperCardView: View {
    let title: String
    let subtitle: String
    let description: String
    let color: Color
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                VStack(alignment: .leading, spacing: 5) {
                    Text(title)
                        .font(.title)
                        .fontWeight(.bold)
                    Text(subtitle)
                        .font(.title3)
                        .foregroundColor(.secondary)
                }
                Spacer()
                Image(systemName: "chevron.right")
                    .font(.title2)
            }
            
            Text(description)
                .font(.body)
                .foregroundColor(.secondary)
                .lineLimit(2)
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(color.opacity(0.1))
        .cornerRadius(15)
        .overlay(
            RoundedRectangle(cornerRadius: 15)
                .stroke(color, lineWidth: 2)
        )
    }
}

struct PaperSelectionView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            PaperSelectionView()
        }
    }
}
