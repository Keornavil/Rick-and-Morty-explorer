import Foundation
import UIKit

protocol CharacterStoreProtocol {
    var characters: [Characters] {get}
    func loadCharacters() async throws
    init (repository: CharactersRepositoryProtocol)
}

final class CharactersStore: CharacterStoreProtocol {
    private var repository: CharactersRepositoryProtocol
     var characters: [Characters] = []
    
    required init(repository: CharactersRepositoryProtocol) {
        self.repository = repository
    }
    func loadCharacters() async throws {
        let fetched = try await repository.fetchCharacters()
        self.characters = fetched
    }
}
