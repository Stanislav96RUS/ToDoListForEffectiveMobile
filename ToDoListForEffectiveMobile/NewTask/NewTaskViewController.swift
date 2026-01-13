//
//  NewTaskViewController.swift
//  ToDoListForEffectiveMobile
//
//  Created by Stanislav on 13.01.2026.
//

import UIKit
import SnapKit

final class NewTaskViewController: UIViewController {
	
	private let coreDataStorage: ICoreDataStorageManager
	private let newTaskView = NewTaskView()
	private let task: ToDoTask
	
	init(task: ToDoTask, coreDataStorage: ICoreDataStorageManager) {
			self.coreDataStorage = coreDataStorage
			self.task = task
			super.init(nibName: nil, bundle: nil)
		}
	
	required init?(coder: NSCoder) {
		fatalError("init(coder:) has not been implemented")
	}
	
	override func viewDidLoad() {
		super.viewDidLoad()
		view = newTaskView
		newTaskView.configurationNewTaskView(task: task)
		saveAndBackTap()
	}
}

private extension NewTaskViewController {
	
	func saveAndBackTap() {
		navigationItem.backAction = UIAction() { [self] _ in
			self.navigationController?.popViewController(animated: true)
			self.coreDataStorage.deleteTask(uuid: task.uuid ?? "")
			self.coreDataStorage.saveTask(task: newTaskView.returnData(task: task))
		}
	}
}
