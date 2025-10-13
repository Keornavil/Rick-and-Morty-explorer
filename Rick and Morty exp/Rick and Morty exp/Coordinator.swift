import Foundation
import UIKit

protocol CoordinatorMain: AnyObject {
    var navigationController: UINavigationController? {get set}
    var assemblyBuilder: AssemblyBuilderProtocol? {get set}
}

protocol CoordinatorProtocol: CoordinatorMain {
    func initialMainViewController()
    func initialDetailView(store: CharacterStoreProtocol, id: Int)
}

final class Coordinator: CoordinatorProtocol {
    var navigationController: UINavigationController?
    var assemblyBuilder: AssemblyBuilderProtocol?
    
    init(navigationController: UINavigationController, assemblyBuilder: AssemblyBuilderProtocol) {
        self.navigationController = navigationController
        self.assemblyBuilder = assemblyBuilder
    }
    
    func initialMainViewController() {
        guard let navigationController = navigationController,
              let mainViewController = assemblyBuilder?.createMainViewModule(coordinator: self)  else {return}
        navigationController.viewControllers = [mainViewController]
    }
    func initialDetailView(store: CharacterStoreProtocol, id: Int) {
        guard let navigationController = navigationController,
              let detailView = assemblyBuilder?.createDetailViewModule(store: store, id: id)  else {return}
        navigationController.pushViewController(detailView, animated: true)
    }
    
}
