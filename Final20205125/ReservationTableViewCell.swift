import UIKit

class ReservationTableViewCell: UITableViewCell {
    
    // 카드 배경 뷰
    private let cardView = UIView()
    
    // 상단 줄: 방 이름 + 날짜/시간
    private let roomLabel = UILabel()
    private let dateTimeLabel = UILabel()
    
    // 하단 줄: 예약자 이름 + 전화번호
    private let nameLabel = UILabel()
    private let phoneLabel = UILabel()
    
    // 날짜 포맷터 (한 번만 생성)
    private static let dateFormatter: DateFormatter = {
        let df = DateFormatter()
        df.locale = Locale(identifier: "ko_KR")
        df.dateFormat = "M월 d일 (E) a h시"
        return df
    }()
    
    // MARK: - 초기화
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupViews()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupViews()
    }
    
    private func setupViews() {
        selectionStyle = .none
        backgroundColor = .clear   // 테이블 셀 배경은 투명
        
        contentView.backgroundColor = .clear
        
        // 카드 스타일
        cardView.backgroundColor = .systemBackground
        cardView.layer.cornerRadius = 14
        cardView.layer.shadowColor = UIColor.black.cgColor
        cardView.layer.shadowOpacity = 0.08
        cardView.layer.shadowOffset = CGSize(width: 0, height: 4)
        cardView.layer.shadowRadius = 8
        
        cardView.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(cardView)
        
        NSLayoutConstraint.activate([
            cardView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            cardView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8),
            cardView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            cardView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16)
        ])
        
        // 라벨 스타일
        roomLabel.font = .systemFont(ofSize: 16, weight: .semibold)
        roomLabel.textColor = .label
        
        dateTimeLabel.font = .systemFont(ofSize: 14, weight: .regular)
        dateTimeLabel.textColor = .secondaryLabel
        dateTimeLabel.textAlignment = .right
        
        nameLabel.font = .systemFont(ofSize: 14, weight: .medium)
        nameLabel.textColor = .label
        
        phoneLabel.font = .systemFont(ofSize: 13, weight: .regular)
        phoneLabel.textColor = .secondaryLabel
        
        // 스택뷰로 정리
        let topRow = UIStackView(arrangedSubviews: [roomLabel, dateTimeLabel])
        topRow.axis = .horizontal
        topRow.alignment = .fill
        topRow.distribution = .fill
        topRow.spacing = 8
        
        let bottomRow = UIStackView(arrangedSubviews: [nameLabel, phoneLabel])
        bottomRow.axis = .horizontal
        bottomRow.alignment = .fill
        bottomRow.distribution = .fill
        bottomRow.spacing = 8
        
        // phoneLabel을 오른쪽 정렬
        phoneLabel.setContentHuggingPriority(.defaultHigh, for: .horizontal)
        phoneLabel.textAlignment = .right
        
        let vStack = UIStackView(arrangedSubviews: [topRow, bottomRow])
        vStack.axis = .vertical
        vStack.spacing = 6
        vStack.translatesAutoresizingMaskIntoConstraints = false
        
        cardView.addSubview(vStack)
        
        NSLayoutConstraint.activate([
            vStack.topAnchor.constraint(equalTo: cardView.topAnchor, constant: 12),
            vStack.bottomAnchor.constraint(equalTo: cardView.bottomAnchor, constant: -12),
            vStack.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 12),
            vStack.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -12)
        ])
    }
    
    // MARK: - 데이터 설정
    
    func configure(with reservation: Reservation) {
        // ⚠️ Reservation 구조체 필드 이름은 프로젝트에 맞게 수정
        // 방 이름
        if reservation.roomName == "연습실1" {
            roomLabel.text = "연습실 1"
        } else if reservation.roomName == "연습실2" {
            roomLabel.text = "연습실 2"
        } else {
            roomLabel.text = reservation.roomName
        }
        
        // 날짜 + 시간
        let formatted = ReservationTableViewCell.dateFormatter.string(from: reservation.date)
        dateTimeLabel.text = formatted
        
        // 예약자 이름 / 전화번호
        nameLabel.text = reservation.name
        phoneLabel.text = reservation.phone
    }
}
