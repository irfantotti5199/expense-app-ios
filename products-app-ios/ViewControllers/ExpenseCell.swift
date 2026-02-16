//
//  ExpenseCell.swift
//  products-app-ios
//
//  Created by Irfan on 15/02/26.
//

import UIKit

class ExpenseCell: UITableViewCell {
    
    static let identifier = "ExpenseCell"
    private let titleLabel = UILabel()
    private let amountLabel = UILabel()
    private let categoryLabel = UILabel()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupUI()
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("Init coder has not been initialized")
    }
    
    private func setupUI() {
        titleLabel.font = .systemFont(ofSize: 16, weight: .semibold)
        amountLabel.font = .systemFont(ofSize: 14)
        categoryLabel.font = .systemFont(ofSize: 13)
        categoryLabel.textColor = .gray
        let stackView = UIStackView(arrangedSubviews: [titleLabel, categoryLabel, amountLabel])
        stackView.axis = .vertical
        stackView.spacing = 4
        
        contentView.addSubview(stackView)
        
        stackView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            stackView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            stackView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            stackView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 10),
            stackView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -10)
            
        ])
        
    }
    
    func configure(with expense:Expense) {
        titleLabel.text = expense.title
        categoryLabel.text = expense.category
        amountLabel.text = "$\(expense.price)"
    }
}
