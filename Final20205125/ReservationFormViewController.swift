import UIKit

class ReservationFormViewController: UIViewController {
    
    // ✅ RoomSelectionViewController에서 넘겨줄 값
    // "연습실1" 또는 "연습실2"가 들어오게 할 거야.
    var selectedRoomName: String = "연습실1"
    
    // ✅ 스토리보드에 연결된 아웃렛들
    @IBOutlet weak var nameTextField: UITextField!
    @IBOutlet weak var emailTextField: UITextField!
    @IBOutlet weak var phoneTextField: UITextField!
    @IBOutlet weak var datePicker: UIDatePicker!
    @IBOutlet weak var reserveButton: UIButton!
    @IBOutlet weak var timeTitleLabel: UILabel!
    
    // ✅ 코드로 만들 시간 선택 SegmentedControl
    private var timeSegmentedControl: UISegmentedControl!
    
    // 09, 12, 15, 18 시
    private let timeSlots = [9, 12, 15, 18]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupUI()
        setupTimeSegmentedControl()
    }
    
    // MARK: - UI 세팅
    
    private func setupUI() {
        // 네비게이션 제목: 선택된 연습실에 따라 다르게
        if selectedRoomName == "연습실1" {
            title = "연습실 1 예약"
        } else if selectedRoomName == "연습실2" {
            title = "연습실 2 예약"
        } else {
            title = "연습실 예약"
        }
        navigationItem.largeTitleDisplayMode = .never
        
        view.backgroundColor = .systemGroupedBackground
        
        // 텍스트필드 스타일 통일
        [nameTextField, emailTextField, phoneTextField].forEach {
            $0?.borderStyle = .none
            $0?.backgroundColor = .secondarySystemBackground
            $0?.layer.cornerRadius = 10
            $0?.layer.masksToBounds = true
            $0?.setLeftPaddingPoints(10)
        }
        
        // 날짜는 "날짜만" 선택 (시간은 SegmentedControl에서)
        datePicker.datePickerMode = .date
        datePicker.preferredDatePickerStyle = .inline
        
        // 예약 버튼 스타일
        reserveButton.layer.cornerRadius = 12
        reserveButton.backgroundColor = .systemBlue
        reserveButton.setTitle("연습실 예약하기", for: .normal)
        reserveButton.setTitleColor(.white, for: .normal)
        reserveButton.titleLabel?.font = .systemFont(ofSize: 17, weight: .semibold)
    }
    
    private func setupTimeSegmentedControl() {
        // 1) 예약 시간 SegmentedControl 생성
        timeSegmentedControl = UISegmentedControl(items: ["09:00", "12:00", "15:00", "18:00"])
        timeSegmentedControl.selectedSegmentIndex = UISegmentedControl.noSegment
        timeSegmentedControl.translatesAutoresizingMaskIntoConstraints = false
        
        timeSegmentedControl.backgroundColor = .secondarySystemBackground
        timeSegmentedControl.selectedSegmentTintColor = .systemBlue.withAlphaComponent(0.15)
        
        view.addSubview(timeSegmentedControl)
        
        NSLayoutConstraint.activate([
            // "예약 시간" 라벨 바로 아래 8pt
            timeSegmentedControl.topAnchor.constraint(equalTo: timeTitleLabel.bottomAnchor, constant: 8),
            timeSegmentedControl.leadingAnchor.constraint(equalTo: timeTitleLabel.leadingAnchor),
            timeSegmentedControl.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            timeSegmentedControl.heightAnchor.constraint(equalToConstant: 44)
        ])
        
        // 2) 날짜 피커(달력) 배치 – 시간 바로 아래, 버튼 위 여백 남기기
        datePicker.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            datePicker.topAnchor.constraint(equalTo: timeSegmentedControl.bottomAnchor, constant: 16),
            datePicker.leadingAnchor.constraint(equalTo: timeSegmentedControl.leadingAnchor),
            datePicker.trailingAnchor.constraint(equalTo: timeSegmentedControl.trailingAnchor),
            datePicker.bottomAnchor.constraint(lessThanOrEqualTo: reserveButton.topAnchor, constant: -16)
        ])
    }





    
    // MARK: - 예약 버튼 액션
    
    @IBAction func reserveButtonTapped(_ sender: UIButton) {
        // 1) 기본 정보 입력 체크
        guard let name = nameTextField.text, !name.isEmpty,
              let email = emailTextField.text, !email.isEmpty,
              let phone = phoneTextField.text, !phone.isEmpty else {
            showAlert(title: "입력 오류", message: "이름, 이메일, 전화번호를 모두 입력해주세요.")
            return
        }
        
        // 2) 시간 슬롯 선택 체크
        let idx = timeSegmentedControl.selectedSegmentIndex
        guard idx != UISegmentedControl.noSegment else {
            showAlert(title: "입력 오류", message: "예약 시간을 선택해주세요.")
            return
        }
        
        // 선택된 시 (9, 12, 15, 18 중 하나)
        let selectedHour = timeSlots[idx]
        
        // 3) 날짜 + 시간 합쳐서 하나의 Date 만들기
        let selectedDateOnly = datePicker.date
        var components = Calendar.current.dateComponents([.year, .month, .day], from: selectedDateOnly)
        components.hour = selectedHour
        components.minute = 0
        
        guard let finalDate = Calendar.current.date(from: components) else {
            showAlert(title: "오류", message: "날짜 계산 중 문제가 발생했습니다.")
            return
        }
        
        // 4) Reservation 객체 생성
        // ⚠️ 여기 부분은 너의 Reservation 정의에 맞춰서 약간 수정 필요할 수 있음
        let reservation = Reservation(
            name: name,
            email: email,
            phone: phone,
            date: finalDate,
            roomName: selectedRoomName,
            durationHours: 1   // 필요에 따라 수정
        )
        
        DataManager.shared.addReservation(reservation)
        
        // 5) 완료 알림 후 메인으로 이동
        let roomTitle = (selectedRoomName == "연습실1") ? "연습실 1" : "연습실 2"
        showAlert(title: "예약 완료",
                  message: "\(roomTitle) 예약이 완료되었습니다.") { _ in
            self.navigationController?.popToRootViewController(animated: true)
        }
    }
    
    // MARK: - Alert 헬퍼
    
    private func showAlert(title: String,
                           message: String,
                           handler: ((UIAlertAction) -> Void)? = nil) {
        let alert = UIAlertController(title: title,
                                      message: message,
                                      preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "확인", style: .default, handler: handler))
        present(alert, animated: true)
    }
}

// MARK: - UITextField 패딩 (없으면 여기 같이 넣어도 됨)

extension UITextField {
    func setLeftPaddingPoints(_ amount: CGFloat) {
        let paddingView = UIView(frame: CGRect(x: 0,
                                               y: 0,
                                               width: amount,
                                               height: self.frame.height))
        self.leftView = paddingView
        self.leftViewMode = .always
    }
}
