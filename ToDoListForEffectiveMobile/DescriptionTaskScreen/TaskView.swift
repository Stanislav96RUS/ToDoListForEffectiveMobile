//
//  TaskView.swift
//  ToDoListForEffectiveMobile
//
//  Created by Stanislav on 13.01.2026.
//

import UIKit
import SnapKit

final class TaskView: UIView {
	
	private let titleLabel = UILabel()
	private let dateLabel = UILabel()
	private let toDoLabel = UILabel()
	
	init() {
		super.init(frame: .zero)
		setupView()
	}
	
	required init?(coder: NSCoder) {
		fatalError("init(coder:) has not been implemented")
	}
}

extension TaskView {
	func configurationTaskView(task: ToDoTask) {
		
		let dateFormatter = DateFormatter()
		dateFormatter.dateFormat = "dd/MM/yyyy"
		let formattedDateString = dateFormatter.string(from: Date())
		
		titleLabel.text = task.userId.description
		dateLabel.text = formattedDateString
		toDoLabel.text = task.todo
	}
}

private extension TaskView {
	
	func setupView() {
		setupTitleLabel()
		setupDatelabel()
		setupToDoLabel()
		setupLayout()
	}
	
	func setupTitleLabel() {
		titleLabel.textColor = .white
		titleLabel.font = UIFont.boldSystemFont(ofSize: 38)
		addSubview(titleLabel)
	}
	
	func setupDatelabel() {
		dateLabel.textColor = .gray
		dateLabel.font = UIFont.systemFont(ofSize: 14, weight: .regular)
		addSubview(dateLabel)
	}
	 
	func setupToDoLabel() {
		toDoLabel.textColor = .white
		toDoLabel.font = UIFont.systemFont(ofSize: 16, weight: .regular)
		toDoLabel.numberOfLines = 0
		toDoLabel.lineBreakMode = .byWordWrapping
		addSubview(toDoLabel)
	}
	
	func setupLayout() {
		titleLabel.snp.makeConstraints { make in
			make.top.equalTo(106)
			make.leading.trailing.equalToSuperview().inset(20)
		}
		dateLabel.snp.makeConstraints { make in
			make.top.equalTo(titleLabel.snp.bottom)
			make.leading.trailing.equalToSuperview().inset(20)
		}
		toDoLabel.snp.makeConstraints { make in
			make.top.equalTo(dateLabel.snp.bottom)
			make.leading.trailing.equalToSuperview().inset(20)
		}
	}
}

