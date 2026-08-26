//
//  Debouncer.swift
//  GrLeaf
//
//  Created by belal medhat on 05/08/2026.
//


import Foundation

final class Debouncer {

    private let duration: Duration
    private var task: Task<Void, Never>?

    init(duration: Duration = .milliseconds(500)) {
        self.duration = duration
    }

    func run(_ action: @escaping @Sendable () async -> Void) {
        task?.cancel()

        task = Task {
            do {
                try await Task.sleep(for: duration)

                guard !Task.isCancelled else { return }

                await action()
            } catch {
                // Cancelled
            }
        }
    }

    func cancel() {
        task?.cancel()
    }
}