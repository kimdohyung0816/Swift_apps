import UIKit

class ReservationListViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {
    
    @IBOutlet weak var tableView: UITableView!
    
    private let cellIdentifier = "ReservationCell"
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        overrideUserInterfaceStyle = .light
        
        title = "예약 확인 / 삭제"
        navigationItem.largeTitleDisplayMode = .never
        
        view.backgroundColor = .white
        tableView.backgroundColor = .white
        tableView.separatorStyle = .none
        tableView.dataSource = self
        tableView.delegate = self
        
        // ✅ 커스텀 셀 등록
        tableView.register(ReservationTableViewCell.self, forCellReuseIdentifier: cellIdentifier)
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        tableView.reloadData()
    }
    
    // MARK: - UITableViewDataSource
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        let count = DataManager.shared.reservations.count
        tableView.backgroundView = (count == 0) ? emptyView() : nil
        return count
    }
    
    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: cellIdentifier,
                                                       for: indexPath) as? ReservationTableViewCell else {
            return UITableViewCell()
        }
        
        let reservation = DataManager.shared.reservations[indexPath.row]
        cell.configure(with: reservation)
        return cell
    }
    
    // MARK: - UITableViewDelegate
    
    func tableView(_ tableView: UITableView,
                   heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 90   // 카드 높이 (원하면 80~110 사이로 조절)
    }
    
    // 스와이프 삭제 (기존에 있던 로직 유지해서 쓰면 됨)
    func tableView(_ tableView: UITableView,
                   trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath)
    -> UISwipeActionsConfiguration? {
        
        let deleteAction = UIContextualAction(style: .destructive,
                                              title: "삭제") { [weak self] _, _, completion in
            self?.confirmDelete(at: indexPath)
            completion(true)
        }
        return UISwipeActionsConfiguration(actions: [deleteAction])
    }
    
    private func confirmDelete(at indexPath: IndexPath) {
        let alert = UIAlertController(title: "삭제 확인",
                                      message: "해당 예약을 삭제하시겠습니까?",
                                      preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "취소", style: .cancel, handler: nil))
        alert.addAction(UIAlertAction(title: "삭제", style: .destructive, handler: { _ in
            DataManager.shared.removeReservation(at: indexPath.row)
            self.tableView.deleteRows(at: [indexPath], with: .automatic)
        }))
        present(alert, animated: true)
    }
    
    // MARK: - 예약 없을 때 빈 화면
    
    private func emptyView() -> UIView {
        let label = UILabel()
        label.text = "예약 내역이 없습니다."
        label.textColor = .secondaryLabel
        label.font = .systemFont(ofSize: 15, weight: .regular)
        label.textAlignment = .center
        
        let container = UIView(frame: tableView.bounds)
        label.translatesAutoresizingMaskIntoConstraints = false
        container.addSubview(label)
        
        NSLayoutConstraint.activate([
            label.centerXAnchor.constraint(equalTo: container.centerXAnchor),
            label.centerYAnchor.constraint(equalTo: container.centerYAnchor)
        ])
        
        return container
    }
}
