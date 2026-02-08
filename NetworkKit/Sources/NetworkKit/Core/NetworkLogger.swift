//
//  File.swift
//  NetworkKit
//
//  Created by belal medhat on 27/01/2026.
//

import Foundation
public protocol NetworkLogger {
    func logRequest(_ request: URLRequest)
    func logResponse(_ response: HTTPURLResponse, data: Data)
    func logError(_ error: Error)
}
public final class NetworkLoggerImpl: NetworkLogger {
    public init() { }
    
    public func logRequest(_ request: URLRequest) {
        print("\n━━━━━━━━━━━━━━━━ 📤 REQUEST ━━━━━━━━━━━━━━━━")
        print("URL: \(request.url?.absoluteString ?? "N/A")")
        print("Method: \(request.httpMethod ?? "N/A")")
        print("Headers:")
        request.allHTTPHeaderFields?
            .sorted(by: { $0.key < $1.key })
            .forEach { print("  • \($0.key): \($0.value)") }

        if let body = request.httpBody {
            print("\nBody:")
            print(prettyJSON(from: body))
        }

        print("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\n")
    }

    public func logResponse(_ response: HTTPURLResponse, data: Data) {
        print("\n━━━━━━━━━━━━━━━━ 📥 RESPONSE ━━━━━━━━━━━━━━━━")
        print("Status: \(response.statusCode)")
        print("Headers:")
        response.allHeaderFields
            .compactMap { ($0.key as? String, "\($0.value)") }
            .forEach { print("  • \($0.0 ?? ""): \($0.1)") }

        print("\nBody:")
        print(prettyJSON(from: data))
        print("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\n")
    }

    public func logError(_ error: Error) {
        print("\n━━━━━━━━━━━━━━━━ ❌ ERROR ━━━━━━━━━━━━━━━━")
        print(error.localizedDescription)
        print("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\n")
    }

    // MARK: - Helpers
    private func prettyJSON(from data: Data) -> String {
        guard
            let json = try? JSONSerialization.jsonObject(with: data),
            let prettyData = try? JSONSerialization.data(
                withJSONObject: json,
                options: [.prettyPrinted]
            ),
            let prettyString = String(data: prettyData, encoding: .utf8)
        else {
            return String(data: data, encoding: .utf8) ?? "Invalid Body"
        }

        return prettyString
    }
}

