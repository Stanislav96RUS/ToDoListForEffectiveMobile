//
//  MainViewController.swift
//  ToDoListForEffectiveMobile
//
//  Created by Stanislav on 07.01.2026.
//

import UIKit
import SnapKit

final class MainViewController: UIViewController {

	private let networkManager = NetworkManager()
	private let coreDataStorage: ICoreDataStorageManager
	private let defaults = UserDefaults.standard
	private let mainView = MainView()
	private var filterData: [ToDoTask] = []
	
	init(coreDataStorage: ICoreDataStorageManager) {
		self.coreDataStorage = coreDataStorage
		super.init(nibName: nil, bundle: nil)
	}
	
	required init?(coder: NSCoder) {
		fatalError("init(coder:) has not been implemented")
	}
	
	override func viewDidLoad() {
		super.viewDidLoad()
		if defaults.bool(forKey: "FirstStart") == false  {
			firstStart()
		} else {
			filterData = coreDataStorage.loadTaskNew(toDoTaskItem: coreDataStorage.loadTask())
			view = mainView
			configureTableView()
			mainView.configureView(count: filterData.count)
		}
		tapAddTaskButton()
	}
	override func viewWillAppear(_ animated: Bool) {
		filterData = coreDataStorage.loadTaskNew(toDoTaskItem: coreDataStorage.loadTask())
		self.mainView.configureView(count: filterData.count)
		self.mainView.tableView.reloadData()
	}
}

private extension MainViewController {
	
	func firstStart() {
		Task {
			do {
				let page = try await networkManager.loadData(type: ToDoS.self)
				print(page)
				for i in page.todos {
					coreDataStorage.saveTask(task: i)
				}
				filterData = coreDataStorage.loadTaskNew(toDoTaskItem: coreDataStorage.loadTask())
				view = mainView
				configureTableView()
				mainView.configureView(count: filterData.count)
				defaults.set(true, forKey: "FirstStart")
			} catch let error as NetworkManager.CustomError {
				print(error)
			}
		}
	}
	
	func configureTableView() {
		mainView.tableView.dataSource = self
		mainView.tableView.delegate = self
		mainView.searchBar.delegate = self
	}
	
	func tapAddTaskButton() {
		let dateFormatter = DateFormatter()
		dateFormatter.dateFormat = "dd/MM/yyyy"
		let formattedDateString = dateFormatter.string(from: Date())
		
		mainView.onTouchAddTask = { [self] in
			self.navigationController?.pushViewController(NewTaskViewController(task: ToDoTask(id: 0, todo: "Введите описание", completed: false, userId: 000, uuid: UUID().uuidString, title: "Введите заголовок", date: formattedDateString), coreDataStorage: coreDataStorage), animated: true)
		}
	}
	
}

extension MainViewController: UISearchBarDelegate {
	
	func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
		
		filterData = []
		
		if searchText == "" {
			filterData = coreDataStorage.loadTaskNew(toDoTaskItem: coreDataStorage.loadTask())
		}
		
		for word in coreDataStorage.loadTaskNew(toDoTaskItem: coreDataStorage.loadTask()) {
			if word.userId.description.uppercased().contains(searchText.uppercased()) {
				filterData.append(word)
			}
		}
		
		self.mainView.configureView(count: filterData.count)
		self.mainView.tableView.reloadData()
	}
}

extension MainViewController: UITableViewDelegate {
	
	func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
		filterData.count
	}
	
	func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
		guard let cell = tableView.dequeueReusableCell(withIdentifier: ToDoCell.identifier, for: indexPath) as? ToDoCell else { return UITableViewCell()
		}
		let data = filterData[indexPath.row]
		cell.configure(titleLabel: data.title ?? "", descriptionLabel: data.todo, dateLabel: data.date, completed: data.completed)
		cell.delegate = self
		return cell
	}
	
	func tableView(_ tableView: UITableView, contextMenuConfigurationForRowAt indexPath: IndexPath, point: CGPoint) -> UIContextMenuConfiguration? {
		return UIContextMenuConfiguration(identifier: nil, previewProvider: nil) { suggestedActions in
			
			let action1 = UIAction(title: "Редактировать", image: UIImage(systemName: "square.and.pencil")) { [self] _ in
				navigationController?.pushViewController(NewTaskViewController(task: filterData[indexPath.row], coreDataStorage: coreDataStorage), animated: true)
			}
			
			let action2 = UIAction(title: "Поделиться", image: UIImage(systemName: "square.and.arrow.up")) { _ in
			}
			
			let action3 = UIAction(title: "Удалить", image: UIImage(systemName: "trash"), attributes: .destructive) { [self] _ in
				
				self.coreDataStorage.deleteTask(uuid: self.filterData[indexPath.row].uuid ?? "")
				filterData = coreDataStorage.loadTaskNew(toDoTaskItem: coreDataStorage.loadTask())
				self.mainView.configureView(count: filterData.count)
				self.mainView.tableView.reloadData()
			}
			return UIMenu(children: [action1, action2, action3])
		}
	}
	func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
		return 124
	}
}

extension MainViewController: UITableViewDataSource {
	
	func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
		navigationController?.pushViewController(TaskViewController(task: filterData[indexPath.row]), animated: true)
	}
}

extension MainViewController: CustomCellDelegate {
	
	func didTapButton(cell: ToDoCell) {
		if let indexPath = mainView.tableView.indexPath(for: cell) {
			let data = coreDataStorage.loadTaskNew(toDoTaskItem: coreDataStorage.loadTask())[indexPath.row]
			cell.strikeText(text: data.title ?? "")
		}
	}
}

