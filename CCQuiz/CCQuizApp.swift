//
//  CCQuizApp.swift
//  CCQuiz
//
//  Created by Thisura Dodangoda on 2026-05-28.
//

import SwiftUI

@main
struct CCQuizApp: App {
    @StateObject private var progressViewModel = ProgressViewModel()

    var body: some Scene {
        WindowGroup {
            HomeView()
                .environmentObject(progressViewModel)
                .preferredColorScheme(.dark)
        }
    }
}
