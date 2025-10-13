import Foundation
import UIKit
import Kingfisher

protocol CharactersRepositoryProtocol {
    func fetchCharacters() async throws -> [Characters]
    func fetchImage(for url: String) async -> UIImage
}

final class CharactersRepository: CharactersRepositoryProtocol {
    
    private let networkService: NetworkServiceProtocol
    
    init(networkService: NetworkServiceProtocol) {
        self.networkService = networkService
    }
    
    func fetchCharacters() async throws -> [Characters] {
        guard let url = createCharactersURL() else {
            throw URLError(.badURL)
        }
        let response: CharactersResponse = try await networkService.fetchData(url: url)
        return response.results
    }
    
    func fetchImage(for url: String) async -> UIImage {
        let defaultImageURL = URL(string: "https://w7.pngwing.com/pngs/912/537/png-transparent-mute-mute-music-no-sound-sound-volume-audio-controls-ui-icons-free-icon.png")
        guard let imageURL = URL(string: url) ?? defaultImageURL else {
            return UIImage()
        }
        do {
            let result = try await KingfisherManager.shared.retrieveImage(with: imageURL)
            return result.image
        } catch {
            return UIImage()
        }
    }
    private func createCharactersURL() -> URL? {
        let scheme = "https"
        let host = "rickandmortyapi.com"
        let path = "/api/character"
        var urlComponents = URLComponents()
        urlComponents.scheme = scheme
        urlComponents.host = host
        urlComponents.path = path
        return urlComponents.url
    }
    
}
