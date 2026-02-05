import UIKit

class MainMenuTableViewController: UITableViewController {
    
    // 메뉴 제목
    let titles = [
        "연습실 예약하기",
        "예약 확인 / 삭제",
        "문의사항(Q&A)"
    ]
    
    // 메뉴 설명(서브텍스트)
    let subtitles = [
        "원하는 날짜와 시간에 연습실을 예약하세요",
        "예약 내역을 한 번에 확인하고 삭제할 수 있어요",
        "궁금한 점을 남기고, 답변을 확인해보세요"
    ]
    
    // SF Symbol 아이콘 이름
    let icons = [
        "calendar.badge.plus",
        "list.bullet.rectangle",
        "bubble.left.and.bubble.right"
    ]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // 네비게이션 바 큰 제목
        title = "WITH 예약 시스템"
        navigationController?.navigationBar.prefersLargeTitles = true
        navigationItem.largeTitleDisplayMode = .always
        
        // 배경색
        tableView.backgroundColor = .systemGroupedBackground
        
        // 요약 카드 헤더 설정
        setupHeaderView()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        // 메인으로 돌아올 때마다 예약 개수 갱신
        setupHeaderView()
    }
    
    // MARK: - Header View (이번 주 예약 카드)
    private func setupHeaderView() {
        let headerHeight: CGFloat = 140
        
        let headerView = UIView(frame: CGRect(
            x: 0,
            y: 0,
            width: tableView.bounds.width,
            height: headerHeight
        ))
        headerView.backgroundColor = .clear
        
        let cardInset: CGFloat = 16
        let cardView = UIView(frame: CGRect(
            x: cardInset,
            y: 16,
            width: tableView.bounds.width - cardInset * 2,
            height: headerHeight - 32
        ))
        
        cardView.backgroundColor = .systemBackground
        cardView.layer.cornerRadius = 16
        cardView.layer.shadowColor = UIColor.black.cgColor
        cardView.layer.shadowOpacity = 0.08
        cardView.layer.shadowOffset = CGSize(width: 0, height: 4)
        cardView.layer.shadowRadius = 8
        
        headerView.addSubview(cardView)
        
        // 작은 제목
        let titleLabel = UILabel(frame: CGRect(
            x: 16,
            y: 14,
            width: cardView.bounds.width - 32,
            height: 18
        ))
        titleLabel.text = "전체 예약 수"
        titleLabel.font = .systemFont(ofSize: 13, weight: .medium)
        titleLabel.textColor = .secondaryLabel
        cardView.addSubview(titleLabel)
        
        // 예약 개수
        let countLabel = UILabel(frame: CGRect(
            x: 16,
            y: 36,
            width: cardView.bounds.width - 32,
            height: 26
        ))
        let count = DataManager.shared.reservations.count
        countLabel.text = "현재 \(count)건의 예약이 있어요"
        countLabel.font = .systemFont(ofSize: 18, weight: .semibold)
        countLabel.textColor = .label
        cardView.addSubview(countLabel)
        
        // 달력 아이콘
        let iconSize: CGFloat = 32
        let iconImageView = UIImageView(frame: CGRect(
            x: cardView.bounds.width - iconSize - 16,
            y: cardView.bounds.height - iconSize - 16,
            width: iconSize,
            height: iconSize
        ))
        iconImageView.image = UIImage(systemName: "calendar")
        iconImageView.tintColor = .systemBlue
        iconImageView.contentMode = .scaleAspectFit
        cardView.addSubview(iconImageView)
        
        tableView.tableHeaderView = headerView
    }
    
    // MARK: - Table view data source
    override func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }

    override func tableView(_ tableView: UITableView,
                            numberOfRowsInSection section: Int) -> Int {
        return titles.count
    }

    override func tableView(_ tableView: UITableView,
                            cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        // ⚠️ Prototype Cell Identifier: "MenuCell"
        let cell = tableView.dequeueReusableCell(withIdentifier: "MenuCell",
                                                 for: indexPath)
        
        cell.textLabel?.text = titles[indexPath.row]
        cell.detailTextLabel?.text = subtitles[indexPath.row]
        
        cell.textLabel?.font = .systemFont(ofSize: 17, weight: .semibold)
        cell.detailTextLabel?.font = .systemFont(ofSize: 13)
        cell.detailTextLabel?.textColor = .secondaryLabel
        
        cell.imageView?.image = UIImage(systemName: icons[indexPath.row])
        cell.imageView?.tintColor = .systemBlue
        
        cell.accessoryType = .disclosureIndicator
        
        return cell
    }
    
    // MARK: - Table view delegate
    override func tableView(_ tableView: UITableView,
                            didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        
        switch indexPath.row {
        case 0:
            performSegue(withIdentifier: "showRoomSelection", sender: nil)
        case 1:
            performSegue(withIdentifier: "showReservationList", sender: nil)
        case 2:
            performSegue(withIdentifier: "showInquiryList", sender: nil)
        default:
            break
        }
    }
}
