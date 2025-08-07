//
//  ErrorView.swift
//  CompareTheMarketExercise
//
//  Created by Lorenzo Personal on 05/08/2025.
//

import SwiftUI
// COMMENT FOR REVIEWER: In our views the number hardcoded
// directly in the view, in a real app we would probably have a design
// guidelines and map these.
struct ErrorView: View {
    let message: String
    let retryAction: () -> Void

    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "exclamationmark.triangle.fill")
                .font(.system(size: 50))
                .foregroundColor(.secondary)
            
            Text(message)
                .font(.headline)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
            
            Button("Try Again", action: retryAction)
                .buttonStyle(.borderedProminent)
        }
    }
}
