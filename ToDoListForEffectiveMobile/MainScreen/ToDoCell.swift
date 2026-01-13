//
//  ToDoCell.swift
//  ToDoListForEffectiveMobile
//
//  Created by Stanislav on 13.01.2026.
//

import UIKit
import SnapKit

protocol CustomCellDelegate: AnyObject {
	func didTapButton(cell: ToDoCell)
}

final class ToDoCell: UITableViewCell {
	
	static let identifier = String(describing: ToDoCell.self)
	weak var delegate: CustomCellDelegate?
	
	private let iconButton = UIButton()
	private let titleLabel = UILabel(frame: .zero)
	private let descriptionLabel = UILabel(frame: .zero)
	private let dateLabel = UILabel(frame: .zero)
	
	override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
		super.init(style: style, reuseIdentifier: reuseIdentifier)
		self.backgroundColor = .black
		configureIconButton()
		configureTitleLabel()
		configureDescriptionLabel()
		configureDateLabel()
		configureLayout()
	}
	
	required init?(coder: NSCoder) {
		fatalError("init(coder:) has not been implemented")
	}
}

extension ToDoCell {
	
	func configure(titleLabel: String, descriptionLabel: String, dateLabel: String?, completed: Bool) {

		let attributedString = NSMutableAttributedString(string: titleLabel)
		
		if completed == false {
			iconButton.isSelected = true
			let range = NSRange(location: 0, length: titleLabel.count)
			attributedString.addAttribute(NSAttributedString.Key.strikethroughStyle, value: NSNumber(value: NSUnderlineStyle.single.rawValue), range: range)
			self.titleLabel.attributedText = attributedString
			self.titleLabel.textColor = .gray
			self.descriptionLabel.textColor = .gray
			self.iconButton.tintColor = .yellow
		} else {
			self.titleLabel.text = titleLabel
			self.descriptionLabel.textColor = .white
			attributedString.removeAttribute(.strikethroughStyle, range: NSMakeRange(0, attributedString.length))
		}
		
		self.dateLabel.text = dateLabel
		self.descriptionLabel.text = descriptionLabel
	}
	
	func strikeText(text: String) {
		let attributedString = NSMutableAttributedString(string: text)
		let range = NSRange(location: 0, length: text.count)
		if iconButton.isSelected {
			descriptionLabel.textColor = .gray
			titleLabel.textColor = .gray
			attributedString.addAttribute(NSAttributedString.Key.strikethroughStyle, value: NSNumber(value: NSUnderlineStyle.single.rawValue), range: range)
		} else {
			descriptionLabel.textColor = .white
			titleLabel.textColor = .white
			attributedString.removeAttribute(.strikethroughStyle, range: NSMakeRange(0, attributedString.length))
		}
		self.titleLabel.attributedText = attributedString
	}
}

private extension ToDoCell {
	
	private func configureDescriptionLabel() {
		addSubview(descriptionLabel)
		descriptionLabel.textColor = .white
		descriptionLabel.font = UIFont.systemFont(ofSize: 14, weight: .regular)
		descriptionLabel.numberOfLines = 0
		descriptionLabel.lineBreakMode = .byWordWrapping
	}
	
	private func configureDateLabel() {
		addSubview(dateLabel)
		dateLabel.textColor = .gray
		dateLabel.font = UIFont.systemFont(ofSize: 14, weight: .regular)
	}
	
	private func configureTitleLabel() {
		addSubview(titleLabel)
		titleLabel.textColor = .white
	}
	
	private func configureIconButton() {
		contentView.addSubview(iconButton)
		let configImage = UIImage.SymbolConfiguration(pointSize: 32, weight: .light)
		let imageNormal = UIImage(systemName: "circle", withConfiguration: configImage)
		let imageSelected = UIImage(systemName: "checkmark.circle", withConfiguration: configImage)
		iconButton.setImage(imageNormal, for: .normal)
		iconButton.setImage(imageSelected, for: .selected)
		if iconButton.isSelected {
			iconButton.tintColor = .yellow
		} else {
			iconButton.tintColor = .gray
		}
		iconButton.addTarget(self, action: #selector(buttonTapped), for: .touchUpInside)
	}
	
	@objc private func buttonTapped() {
		iconButton.isSelected.toggle()
		if iconButton.isSelected {
			iconButton.tintColor = .yellow
			titleLabel.textColor = .gray
		} else {
			iconButton.tintColor = .gray
			titleLabel.textColor = .white
		}
		delegate?.didTapButton(cell: self)
	}
	
	private func configureLayout() {

		iconButton.snp.makeConstraints { make in
			make.leading.equalToSuperview()
			make.top.equalToSuperview().inset(12)
		}
		titleLabel.snp.makeConstraints { make in
			make.leading.equalToSuperview().inset(48)
			make.top.equalToSuperview().inset(20)
		}
		descriptionLabel.snp.makeConstraints { make in
			make.leading.equalToSuperview().inset(48)
			make.trailing.equalToSuperview()
			make.top.equalTo(titleLabel.snp.bottom)
			make.height.equalTo(36)
		}
		dateLabel.snp.makeConstraints { make in
			make.leading.equalToSuperview().inset(48)
			make.trailing.equalToSuperview()
			make.top.equalTo(descriptionLabel.snp.bottom)
			make.height.equalTo(16)
		}
	}
}
