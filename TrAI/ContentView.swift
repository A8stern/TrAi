//
//  ContentView.swift
//  TrAI
//
//  Created by Kovalev Gleb on 20.05.2026.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        WelcomeView()
    }
}

#Preview {
    ContentView()
        .environmentObject(AppRouter())
}
