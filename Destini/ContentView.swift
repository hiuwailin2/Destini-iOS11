//
//  ContentView.swift
//  DSE History Exam Practice
//
//  Main navigation view
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationView {
            PaperSelectionView()
        }
        .navigationViewStyle(StackNavigationViewStyle())
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
