import Foundation

struct APIClient {
    var baseURL: URL

  func health() async throws -> Data {
    let url = baseURL.appending(path: "api/v1/health")
        return try await URLSession.shared.data(from: url).0
    }
}