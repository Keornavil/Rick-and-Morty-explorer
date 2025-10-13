import UIKit
import Combine
import Kingfisher

class MainViewController: UIViewController {
    private let viewModel: MainViewModelProtocol
    private var tableView = UITableView()
    private var searchBar = UISearchBar()
    private var filterButton = UIBarButtonItem()
    private var cancellables = Set<AnyCancellable>()
    
    init(viewModel: MainViewModelProtocol) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .blue
        setupTableView()
        setupSearchBar()
        view.addSubview(searchBar)
        view.addSubview(tableView)
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])
        bindViewModel()
    }
}
extension MainViewController: UITableViewDataSource, UITableViewDelegate {
    func setupTableView() {
        tableView.dataSource = self
        tableView.delegate = self
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.register(CustomCell.self, forCellReuseIdentifier: "cell")
        tableView.backgroundColor = .white
        tableView.keyboardDismissMode = .onDragWithAccessory
    }
    func bindViewModel() {
        viewModel.cellDataPublisher
            .receive(on: RunLoop.main)
            .sink { [weak self] _ in
                self?.tableView.reloadData()
                self?.setupFilterButton()
            }.store(in: &cancellables)
    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        viewModel.countOfCharacters()
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 100
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath) as? CustomCell else {
            fatalError()
        }
        let character = viewModel.character(at: indexPath.row)
        //cell.id = character.id
        cell.nameLabel.text = character.name
        cell.statusLifeLabel.text = character.status
        if let url = URL(string: character.imageURL) {
                    cell.imageCharacter.kf.setImage(with: url)
                } else {
                    cell.imageCharacter.image = UIImage()
                }
        cell.backgroundColor = colorForStatus(character.status)
        return cell
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        //guard let cell = tableView.cellForRow(at: indexPath) as? CustomCell else { return }
        //guard let id = cell.id else { return }
        let character = viewModel.character(at: indexPath.row)
        viewModel.showDetailScreen(id: character.id)
        print("ID ячейки: \(character.id)")
    }
}

extension MainViewController: UISearchBarDelegate {
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        viewModel.applySearchQuery(searchText)
    }
    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        searchBar.resignFirstResponder()
    }
    func searchBarCancelButtonClicked(_ searchBar: UISearchBar) {
        searchBar.text = ""
        searchBar.resignFirstResponder()
        viewModel.applySearchQuery("")
    }
    
    func setupSearchBar() {
        searchBar.delegate = self
        searchBar.placeholder = "Введите имя"
        searchBar.backgroundColor = .white
        searchBar.translatesAutoresizingMaskIntoConstraints = false
        navigationItem.titleView = searchBar
    }
    func setupFilterButton() {
        let statuses = viewModel.availableStatuses()
        let current = viewModel.currentStatus ?? "All"

        var actions: [UIAction] = []
        for status in statuses {
            let action = UIAction(
                title: status,
                state: status == current ? .on : .off
            ) { [weak self] _ in
                self?.viewModel.applyStatusFilter(status == "All" ? nil : status)
                self?.setupFilterButton()
            }
            actions.append(action)
        }
        let filterImage = UIImage(systemName: "line.3.horizontal.decrease")
        filterButton = UIBarButtonItem(image: filterImage, style: .plain, target: nil, action: nil)
        filterButton.menu = UIMenu(children: actions)
        navigationItem.rightBarButtonItem = filterButton
    }
    private func colorForStatus(_ status: String) -> UIColor {
        switch status.lowercased() {
        case "alive": return UIColor.systemGreen.withAlphaComponent(0.3)
        case "dead": return UIColor.systemRed.withAlphaComponent(0.3)
        default: return UIColor.systemGray.withAlphaComponent(0.3)
        }
    }
}

class CustomCell: UITableViewCell {
    var id: Int?
    var nameLabel = UILabel()
    var statusLifeLabel = UILabel()
    var imageCharacter = UIImageView()
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupImageView()
        nameLabel = setupLabel(textColor: .black, textAlignment: .center, fontSize: 20)
        statusLifeLabel = setupLabel(textColor: .gray, textAlignment: .center, fontSize: 15)
        setupCell()
        backgroundColor = .white
    }
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    private func setupLabel(textColor: UIColor, textAlignment: NSTextAlignment, fontSize: CGFloat) -> UILabel {
        let label = UILabel()
        label.textColor = textColor
        label.textAlignment = textAlignment
        label.font = UIFont.systemFont(ofSize: fontSize)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }
    private func setupImageView() {
        imageCharacter.contentMode = .scaleAspectFit
        imageCharacter.clipsToBounds = true
        imageCharacter.layer.masksToBounds = true
        imageCharacter.layer.cornerRadius = 20
        imageCharacter.translatesAutoresizingMaskIntoConstraints = false
    }
    private func setupCell() {
        contentView.addSubview(imageCharacter)
        contentView.addSubview(nameLabel)
        contentView.addSubview(statusLifeLabel)
        NSLayoutConstraint.activate([
            imageCharacter.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 15),
            imageCharacter.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 10),
            imageCharacter.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -10),
            imageCharacter.widthAnchor.constraint(equalTo: imageCharacter.heightAnchor),
            
            nameLabel.leadingAnchor.constraint(equalTo: imageCharacter.trailingAnchor, constant: 12),
            nameLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -12),
            nameLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 10),
            
            statusLifeLabel.leadingAnchor.constraint(equalTo: nameLabel.leadingAnchor),
            statusLifeLabel.trailingAnchor.constraint(equalTo: nameLabel.trailingAnchor),
            statusLifeLabel.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 10)
        ])
        selectionStyle = .none
    }
}

