//
//  File.swift
//  UIComponentsKit
//
//  Created by belal medhat on 21/08/2026.
//

//import SwiftUI
//struct NetworkErrorEmptyState: View {
//    let action: (() -> Void)?
//    var body: some View {
//        EmptyStateCard {
//            VStack(spacing: 0) {
//
//                StatusBadge(
//                    title: "Connection Error",
//                    systemName: "wifi.slash"
//                )
//                .padding(.bottom, 12)
//
//                EmptyStateIcon(
//                    systemName: "cloud.slash",
//                    size: 72,
//                    background: Color.red.opacity(0.08),
//                    foreground: .red
//                )
//                .padding(.bottom, 16)
//
//                Text("Unable to Load Data")
//                    .font(.system(size: 17, weight: .bold))
//                    .padding(.bottom, 8)
//
//                Text(
//                    "Check your internet connection and try again. " +
//                    "Your saved plants are still available offline."
//                )
//                .font(.system(size: 13))
//                .foregroundStyle(.secondary)
//                .multilineTextAlignment(.center)
//                .lineSpacing(2)
//                .frame(maxWidth: 260)
//                .padding(.bottom, 20)
//
//                HStack(spacing: 10) {
//
//                    EmptyStateButton(
//                        title: "Retry",
//                        systemName: "arrow.clockwise",
//                        style: .destructive,
//                        action: action
//                    )
//
//                    EmptyStateButton(
//                        title: "Go Offline",
//                        style: .secondary,
//                        action: nil
//                    )
//                }
//            }
//        }
//    }
//}
