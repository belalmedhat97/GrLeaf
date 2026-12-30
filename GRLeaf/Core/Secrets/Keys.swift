import Foundation
import NetworkKit

nonisolated enum Keys {
    private enum ConfigurationError: Error {
        case missingPlantKey
    }

    private static let values: [String: String] = {
        guard let url = Bundle.main.url(forResource: "APIKeys", withExtension: "plist"),
              let data = try? Data(contentsOf: url),
              let keys = try? PropertyListDecoder().decode([String: String].self, from: data) else {
            return [:]
        }
        return keys.filter { !$0.value.isEmpty }
    }()

    static func plant() throws -> String {
        guard let key = values["plant"] else {
            throw ConfigurationError.missingPlantKey
        }
        return key
    }

    static func back4AppHeaders(json: Bool = false) -> HTTPHeaders {
        var headers = HTTPHeaders()
        headers["X-Parse-Application-Id"] = values["back4AppApplicationID"]
        headers["X-Parse-REST-API-Key"] = values["back4AppRESTKey"]
        if json {
            headers["Content-Type"] = "application/json"
        }
        return headers
    }
}
