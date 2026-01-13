//
//  MainView.swift
//  ToDoListForEffectiveMobile
//
//  Created by Stanislav on 13.01.2026.
//

import UIKit
import SnapKit

final class MainView: UIView {
	
	let tableView = UITableView(frame: .zero, style: .plain)
	let searchBar = UISearchBar()
	var onTouchAddTask: (() -> Void)?
	private let titleLabel = UILabel()
	private let grayView = UIView()
	private let countTaskLabel = UILabel()
	private let editButton = UIButton()
	

	init() {
		super.init(frame: .zero)
		setupView()
	}
	
	required init?(coder: NSCoder) {
		fatalError("init(coder:) has not been implemented")
	}
}

extension MainView {
	
	func configureView(count: Int) {
		countTaskLabel.text = "\(count) Задач"
	}
}

private extension MainView {
	
	func setupView() {
		setupTitleLabel()
		setupSearchBar()
		setupTableView()
		setupGrayView()
		setupCountTaskLabel()
		setupEditButton()
		setupLayout()
	}
	
	func setupTitleLabel() {
		titleLabel.font = UIFont.boldSystemFont(ofSize: 38)
		titleLabel.text = "Задачи"
		titleLabel.textColor = .white
		addSubview(titleLabel)
	}
	
	func setupSearchBar() {
		searchBar.searchBarStyle = .minimal
		searchBar.searchTextField.backgroundColor = .darkGray
		addSubview(searchBar)
	}
	
	func setupTableView() {
		tableView.register(ToDoCell.self, forCellReuseIdentifier: ToDoCell.identifier)
		tableView.backgroundColor = .black
		tableView.separatorColor = .gray
		addSubview(tableView)
	}
	
	func setupGrayView() {
		grayView.backgroundColor = .darkGray
		addSubview(grayView)
	}
	
	func setupCountTaskLabel() {
		countTaskLabel.font = UIFont.systemFont(ofSize: 14, weight: .regular)
		countTaskLabel.textColor = .white
		grayView.addSubview(countTaskLabel)
	}
	
	func setupEditButton() {
		let configImage = UIImage.SymbolConfiguration(pointSize: 28, weight: .light)
		let imageNormal = UIImage(systemName: "square.and.pencil", withConfiguration: configImage)
		editButton.tintColor = .yellow
		editButton.setImage(imageNormal, for: .normal)
		editButton.addTarget(self, action: #selector(buttonTapped), for: .touchUpInside)
		grayView.addSubview(editButton)
	}
	
	@objc func buttonTapped() {
		self.onTouchAddTask?()
	}
	
	func setupLayout() {
		titleLabel.snp.makeConstraints { make in
			make.top.equalTo(58)
			make.leading.trailing.equalToSuperview().inset(20)
		}
		searchBar.snp.makeConstraints { make in
			make.top.equalTo(titleLabel.snp.bottom)
			make.leading.trailing.equalToSuperview().inset(10)
		}
		tableView.snp.makeConstraints { make in
			make.top.equalTo(searchBar.snp.bottom)
			make.bottom.equalTo(grayView.snp.top)
			make.leading.trailing.equalToSuperview().inset(20)
		}
		grayView.snp.makeConstraints { make in
			make.bottom.equalToSuperview()
			make.leading.trailing.equalToSuperview()
			make.height.equalTo(106)
		}
		countTaskLabel.snp.makeConstraints { make in
			make.top.equalToSuperview().inset(24)
			make.centerX.equalToSuperview()
		}
		editButton.snp.makeConstraints { make in
			make.top.equalToSuperview().inset(14)
			make.trailing.equalToSuperview().inset(20)
		}
	}
}
