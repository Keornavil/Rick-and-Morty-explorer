import Foundation

protocol NetworkServiceProtocol {
    func fetchData<T: Decodable>(url: URL) async throws -> T
}

class NetworkServiceWithAsync: NetworkServiceProtocol {
    func fetchData<T>(url: URL) async throws -> T where T : Decodable {
        let response = try await URLSession.shared.data(from: url)
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        let results = try decoder.decode(T.self, from: response.0)
        return results
    }
}
