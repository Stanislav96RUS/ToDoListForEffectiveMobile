//
//  TaskViewController.swift
//  ToDoListForEffectiveMobile
//
//  Created by Stanislav on 13.01.2026.
//

import UIKit

final class TaskViewController: UIViewController {
	
	private let taskView = TaskView()
	private let task: ToDoTask
	
	init(task: ToDoTask) {
			self.task = task
			super.init(nibName: nil, bundle: nil)
		}
	
	required init?(coder: NSCoder) {
		fatalError("init(coder:) has not been implemented")
	}
	
	override func viewDidLoad() {
		super.viewDidLoad()
		view = taskView
		taskView.configurationTaskView(task: task)
	}
}

