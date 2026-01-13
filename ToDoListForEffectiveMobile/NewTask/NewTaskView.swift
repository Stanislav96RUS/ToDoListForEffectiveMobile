//
//  NewTaskView.swift
//  ToDoListForEffectiveMobile
//
//  Created by Stanislav on 13.01.2026.
//

import UIKit
import SnapKit

final class NewTaskView: UIView {
	
	private let titleTextField = UITextField()
	private let dateLabel = UILabel()
	private let toDoTextField = UITextField()
	
	init() {
		super.init(frame: .zero)
		setupView()
	}
	
	required init?(coder: NSCoder) {
		fatalError("init(coder:) has not been implemented")
	}
}

extension NewTaskView {
	
	func configurationNewTaskView(task: ToDoTask) {
		dateLabel.text = task.date
		toDoTextField.text = task.todo
		titleTextField.text = task.title
	}
	
	func returnData(task: ToDoTask) -> ToDoTask {
		ToDoTask(id: task.id, todo: toDoTextField.text ?? "", completed: false, userId: task.userId, uuid: task.uuid, title: titleTextField.text, date: task.date)
	}
}

private extension NewTaskView {
	
	func setupView() {
		setupTitleTextField()
		setupDatelabel()
		setupToDoTextField()
		setupLayout()
	}
	
	func setupTitleTextField() {
		titleTextField.textColor = .white
		titleTextField.backgroundColor = .gray
		titleTextField.font = UIFont.boldSystemFont(ofSize: 38)
		addSubview(titleTextField)
	}
	
	func setupDatelabel() {
		dateLabel.textColor = .gray
		dateLabel.font = UIFont.systemFont(ofSize: 14, weight: .regular)
		addSubview(dateLabel)
	}
	 
	func setupToDoTextField() {
		toDoTextField.textColor = .white
		toDoTextField.backgroundColor = .gray
		toDoTextField.font = UIFont.systemFont(ofSize: 16, weight: .regular)
		addSubview(toDoTextField)
	}
	
	func setupLayout() {
		titleTextField.snp.makeConstraints { make in
			make.top.equalTo(106)
			make.leading.trailing.equalToSuperview().inset(20)
		}
		dateLabel.snp.makeConstraints { make in
			make.top.equalTo(titleTextField.snp.bottom)
			make.leading.trailing.equalToSuperview().inset(20)
		}
		toDoTextField.snp.makeConstraints { make in
			make.top.equalTo(dateLabel.snp.bottom)
			make.leading.trailing.equalToSuperview().inset(20)
		}
	}
}
