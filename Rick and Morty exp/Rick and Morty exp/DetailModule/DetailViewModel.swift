import Foundation
import Combine

protocol DetailViewModelProtocol: ObservableObject {
    var character: Detail { get }
    var characterPublisher: AnyPublisher<Detail, Never> { get }
    init(store: CharacterStoreProtocol, id: Int)
}

final class DetailViewModel: DetailViewModelProtocol {
    @Published private(set) var character: Detail
    var characterPublisher: AnyPublisher<Detail, Never> {
        $character.eraseToAnyPublisher()
    }
    private let store: CharacterStoreProtocol
    private let id: Int
    private var cancellables = Set<AnyCancellable>()
    required init(store: CharacterStoreProtocol, id: Int) {
        self.store = store
        self.id = id
        guard let characterModel = store.characters.first(where: { $0.id == id }) else {
            fatalError("Персонаж с id \(id) не найден")
        }
        let episodeNumbers = characterModel.episode.compactMap { urlString -> Int? in
            guard let lastComponent = urlString.split(separator: "/").last,
                  let number = Int(lastComponent) else { return nil }
            return number
        }
        self.character = Detail(name: characterModel.name,
                                status: characterModel.status,
                                species: characterModel.species,
                                type: characterModel.type,
                                gender: characterModel.gender,
                                origin: "Origin: \(characterModel.origin.name)",
                                location: "Location: \(characterModel.location.name)",
                                imageURL: characterModel.image,
                                episodeNumbers: episodeNumbers)
    }
}


