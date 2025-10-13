import Foundation
import UIKit
import SwiftUI

protocol AssemblyBuilderProtocol {
    func createMainViewModule(coordinator: CoordinatorProtocol) -> UIViewController
    func createDetailViewModule(store: CharacterStoreProtocol, id: Int) -> UIViewController
}

final class AssemblyBuilder: AssemblyBuilderProtocol {
    
    func createMainViewModule(coordinator: CoordinatorProtocol) -> UIViewController {
        let networkService = NetworkServiceWithAsync()
        let charactersRepository = CharactersRepository(networkService: networkService)
        let store = CharactersStore(repository: charactersRepository)
        let viewModel = MainViewModel(store: store, coordinator: coordinator)
        let view = MainViewController(viewModel: viewModel)
        return view
    }
    func createDetailViewModule(store: CharacterStoreProtocol, id: Int) -> UIViewController {
        let viewModel = DetailViewModel(store: store, id: id)
        let view = DetailView(viewModel: viewModel)
        return UIHostingController(rootView: view)
    }
}
