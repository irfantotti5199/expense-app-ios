//
//  ViewController.swift
//  products-app-ios
//
//  Created by Irfan on 15/02/26.
//

import UIKit

class ExpenseViewController: UIViewController {
    private let tableView = UITableView()
    private let viewModel = ExpenseViewModel()
    private let spinner = UIActivityIndicatorView(style: .medium)
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Expenses"
        view.backgroundColor = .white
        
        setupTableView()
        
        Task {
            spinner.startAnimating()
            await viewModel.fetchInitialData()
            spinner.stopAnimating()
            tableView.reloadData()
        }
        
        
        
    }
    
    private func setupTableView() {
        view.addSubview(tableView)
        tableView.frame = view.bounds
        tableView.register(ExpenseCell.self, forCellReuseIdentifier: ExpenseCell.identifier)
        tableView.dataSource = self
        tableView.delegate = self
        
        spinner.hidesWhenStopped = true
        
        tableView.tableFooterView = spinner
        
    }
    
}

extension ExpenseViewController: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.expenses.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: ExpenseCell.identifier, for: indexPath) as! ExpenseCell
        
        let expense = viewModel.expenses[indexPath.row]
        cell.configure(with: expense)
        return cell
    }
    
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let position = scrollView.contentOffset.y
        if position > (tableView.contentSize.height - scrollView.frame.size.height - 100) {
            Task {
                spinner.startAnimating()
                await viewModel.loadMore()
                spinner.stopAnimating()
                tableView.reloadData()
            }
        }
    }
    
    func tableView(_ tableView: UITableView, trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath) -> UISwipeActionsConfiguration? {
        let delete = UIContextualAction(style: .destructive, title: "Delete") {
            _,_, completion in
            self.viewModel.deleteExpenses(at: indexPath.row)
            tableView.deleteRows(at: [indexPath], with: .automatic)
            completion(true)
        }
        return UISwipeActionsConfiguration(actions: [delete])
    }
    
    
}

