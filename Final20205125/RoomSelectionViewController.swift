import UIKit

class RoomSelectionViewController: UIViewController {
    
    private let stackView = UIStackView()
    private let room1Button = UIButton(type: .system)
    private let room2Button = UIButton(type: .system)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        title = "연습실 선택"
        view.backgroundColor = .systemGroupedBackground
        
        setupStackView()
        setupRoomButtons()
    }
    
    private func setupStackView() {
        stackView.axis = .horizontal
        stackView.alignment = .fill
        stackView.distribution = .fillEqually
        stackView.spacing = 16
        
        stackView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stackView)
        
        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 24),
            stackView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            stackView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            stackView.heightAnchor.constraint(equalToConstant: 200)
        ])
    }
    
    private func setupRoomButtons() {
        // 공통 스타일
        [room1Button, room2Button].forEach { button in
            button.backgroundColor = .systemBackground
            button.layer.cornerRadius = 12
            button.layer.shadowColor = UIColor.black.cgColor
            button.layer.shadowOpacity = 0.08
            button.layer.shadowOffset = CGSize(width: 0, height: 4)
            button.layer.shadowRadius = 8
            
            button.clipsToBounds = true
            button.tintColor = .white
            button.titleLabel?.font = .systemFont(ofSize: 16, weight: .semibold)
            button.setTitleColor(.white, for: .normal)
            button.contentHorizontalAlignment = .center
            button.contentVerticalAlignment = .bottom
            button.contentEdgeInsets = UIEdgeInsets(top: 8, left: 8, bottom: 12, right: 8)
        }
        
        // 연습실 1
        room1Button.setTitle("연습실 1", for: .normal)
        if let img = UIImage(named: "practice_room1") {
            room1Button.setBackgroundImage(img, for: .normal)
        } else {
            room1Button.backgroundColor = .systemBlue   // 이미지 없으면 색만
        }
        room1Button.addTarget(self, action: #selector(room1Tapped), for: .touchUpInside)
        
        // 연습실 2
        room2Button.setTitle("연습실 2", for: .normal)
        if let img = UIImage(named: "practice_room2") {
            room2Button.setBackgroundImage(img, for: .normal)
        } else {
            room2Button.backgroundColor = .systemGreen
        }
        room2Button.addTarget(self, action: #selector(room2Tapped), for: .touchUpInside)
        
        // 스택뷰에 추가
        stackView.addArrangedSubview(room1Button)
        stackView.addArrangedSubview(room2Button)
    }
    
    @objc private func room1Tapped() {
        goToForm(roomName: "연습실1")
    }
    
    @objc private func room2Tapped() {
        goToForm(roomName: "연습실2")
    }
    
    private func goToForm(roomName: String) {
        // Main.storyboard에서 ReservationFormViewController를 찾아서 push
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        guard let formVC = storyboard.instantiateViewController(withIdentifier: "ReservationFormViewController") as? ReservationFormViewController else {
            return
        }
        formVC.selectedRoomName = roomName
        navigationController?.pushViewController(formVC, animated: true)
    }
}
