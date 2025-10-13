
import Combine

protocol MainViewModelProtocol: AnyObject {
    func applyStatusFilter(_ status: String?)
    func applySearchQuery(_ query: String)
    func availableStatuses() -> [String]
    func countOfCharacters() -> Int
    func character(at index: Int) -> CharacterCellData
    func showDetailScreen(id: Int)
    var cellDataPublisher: AnyPublisher<[CharacterCellData], Never> {get}
    var currentStatus: String? {get}
    init(store: CharacterStoreProtocol,coordinator: CoordinatorProtocol)
}

final class MainViewModel: MainViewModelProtocol {
    @Published private(set) var cellDataArray: [CharacterCellData] = []
    private let store: CharacterStoreProtocol
    private let coordinator: CoordinatorProtocol
    private(set) var currentStatus: String? = nil
    private var searchQuery: String = ""
    var cellDataPublisher: AnyPublisher<[CharacterCellData], Never> {
        $cellDataArray.eraseToAnyPublisher()
    }
    required init(store: CharacterStoreProtocol, coordinator: CoordinatorProtocol) {
        self.store = store
        self.coordinator = coordinator
        loadData()
    }
    func loadData() {
        Task {
            do {
                try await store.loadCharacters()
                filterContent()
            } catch {
                print("Ошибка загрузки данных: \(error)")
            }
        }
    }
    func countOfCharacters() -> Int { cellDataArray.count}
    func character(at index: Int) -> CharacterCellData { cellDataArray[index] }
    func applyStatusFilter(_ status: String?) {
        currentStatus = status
        filterContent()
    }
    func applySearchQuery(_ query: String) {
        searchQuery = query
        filterContent()
    }
    private func filterContent() {
        let filtered = store.characters.filter { character in
            let matchesStatus = currentStatus == nil || currentStatus == "All" || character.status.lowercased() == currentStatus!.lowercased()
            let matchesName = searchQuery.isEmpty || character.name.lowercased().contains(searchQuery.lowercased())
            return matchesStatus && matchesName
        }
        cellDataArray = filtered.map { character in
            return CharacterCellData(
                id: character.id,
                name: character.name,
                status: character.status,
                imageURL: character.image
            )
        }
    }
    func availableStatuses() -> [String] {
        let statuses = store.characters.map { $0.status }
        return ["All"] + Array(Set(statuses)).sorted()
    }
    func showDetailScreen(id: Int) {
        coordinator.initialDetailView(store: store, id: id)
    }
}
