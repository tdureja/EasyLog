//
//  UnreadableDataView.swift
//  EasyLog
//

import SwiftUI

/// Shown instead of the app when the saved data can't be read, so nothing can be saved over it.
struct UnreadableDataView: View {
    var body: some View {
        ZStack {
            Theme.bg.ignoresSafeArea()

            VStack(spacing: 16) {
                Text("Can't open your workouts")
                    .font(.title2.bold())
                    .foregroundColor(Theme.textPrimary)

                Text("This version of EasyLog can't read the workouts saved on this phone. They haven't been changed or deleted. Don't delete the app, because that would erase them. A fixed version of EasyLog should be able to open them.")
                    .multilineTextAlignment(.center)
                    .foregroundColor(Theme.textPrimary)
            }
            .padding(32)
        }
    }
}

#Preview {
    UnreadableDataView()
}
