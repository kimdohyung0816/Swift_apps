import UIKit

class InquiryDetailViewController: UIViewController, UITextViewDelegate {
    
    @IBOutlet weak var titleLabel: UILabel!          // 문의 제목 표시
    @IBOutlet weak var contentTextView: UITextView!  // 문의 내용 표시(읽기 전용)
    
    @IBOutlet weak var answerLabel: UILabel!         // "답변" 라벨
    @IBOutlet weak var answerTextView: UITextView!   // 답변 입력
    @IBOutlet weak var answerButton: UIButton!       // 답변 등록/수정 버튼
    
    var inquiry: Inquiry!    // 목록에서 전달받는 문의 데이터
    
    // 답변 TextView용 플레이스홀더
    private let answerPlaceholderLabel = UILabel()
    
    // 전체를 감싸는 스택뷰
    private let formStackView = UIStackView()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        title = "문의 상세"
        navigationItem.largeTitleDisplayMode = .never
        
        setupUI()
        setupLayout()
        applyInquiry()
    }
    
    // MARK: - UI 스타일 세팅
    
    private func setupUI() {
        view.backgroundColor = .systemGroupedBackground
        
        // 제목 라벨 (문의 제목)
        titleLabel.font = .systemFont(ofSize: 18, weight: .semibold)
        titleLabel.textColor = .label
        
        // 문의 내용 TextView : 읽기 전용 카드 스타일
        contentTextView.isEditable = false
        contentTextView.backgroundColor = .white
        contentTextView.layer.cornerRadius = 12
        contentTextView.layer.shadowColor = UIColor.black.cgColor
        contentTextView.layer.shadowOpacity = 0.05
        contentTextView.layer.shadowOffset = CGSize(width: 0, height: 2)
        contentTextView.layer.shadowRadius = 4
        contentTextView.textContainerInset = UIEdgeInsets(top: 12, left: 10,
                                                          bottom: 12, right: 10)
        contentTextView.font = .systemFont(ofSize: 15)
        
        // "답변" 라벨
        answerLabel.font = .systemFont(ofSize: 17, weight: .semibold)
        answerLabel.textColor = .label
        
        // 답변 TextView : 입력용 카드 스타일
        answerTextView.backgroundColor = UIColor.systemBlue.withAlphaComponent(0.05)
        answerTextView.layer.cornerRadius = 12
        answerTextView.layer.borderWidth = 1
        answerTextView.layer.borderColor = UIColor.systemBlue.withAlphaComponent(0.3).cgColor
        answerTextView.textContainerInset = UIEdgeInsets(top: 12, left: 10,
                                                         bottom: 12, right: 10)
        answerTextView.font = .systemFont(ofSize: 15)
        answerTextView.delegate = self
        
        // 답변 플레이스홀더
        answerPlaceholderLabel.text = "답변을 입력해주세요"
        answerPlaceholderLabel.textColor = .placeholderText
        answerPlaceholderLabel.font = .systemFont(ofSize: 14)
        answerPlaceholderLabel.translatesAutoresizingMaskIntoConstraints = false
        
        answerTextView.addSubview(answerPlaceholderLabel)
        NSLayoutConstraint.activate([
            answerPlaceholderLabel.topAnchor.constraint(equalTo: answerTextView.topAnchor, constant: 16),
            answerPlaceholderLabel.leadingAnchor.constraint(equalTo: answerTextView.leadingAnchor, constant: 14)
        ])
        
        // 버튼 스타일
        answerButton.layer.cornerRadius = 12
        answerButton.backgroundColor = .systemBlue
        answerButton.setTitleColor(.white, for: .normal)
        answerButton.titleLabel?.font = .systemFont(ofSize: 16, weight: .semibold)
    }
    
    // MARK: - StackView 레이아웃 (간격/배치)
    
    private func setupLayout() {
        // 오토레이아웃 설정
        [titleLabel, contentTextView, answerLabel, answerTextView, answerButton].forEach {
            $0?.translatesAutoresizingMaskIntoConstraints = false
        }
        
        // 스토리보드 상 기존 위치에서 제거 후 스택뷰로 재배치
        titleLabel.removeFromSuperview()
        contentTextView.removeFromSuperview()
        answerLabel.removeFromSuperview()
        answerTextView.removeFromSuperview()
        answerButton.removeFromSuperview()
        
        formStackView.axis = .vertical
        formStackView.alignment = .fill
        formStackView.distribution = .fill
        formStackView.spacing = 8
        formStackView.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(formStackView)
        
        // 순서대로 추가
        formStackView.addArrangedSubview(titleLabel)
        formStackView.addArrangedSubview(contentTextView)
        formStackView.addArrangedSubview(answerLabel)
        formStackView.addArrangedSubview(answerTextView)
        formStackView.addArrangedSubview(answerButton)
        
        // 문의 내용/답변 박스 높이(필요에 따라 조절 가능)
        contentTextView.heightAnchor.constraint(equalToConstant: 120).isActive = true
        answerTextView.heightAnchor.constraint(equalToConstant: 160).isActive = true
        
        // 구간별 간격
        formStackView.setCustomSpacing(12, after: titleLabel)        // 제목 ↔ 내용
        formStackView.setCustomSpacing(16, after: contentTextView)   // 내용 ↔ "답변"
        formStackView.setCustomSpacing(24, after: answerTextView)    // 답변 ↔ 버튼
        
        // 스택뷰 위치 (위/양옆 여백)
        NSLayoutConstraint.activate([
            formStackView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 24),
            formStackView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            formStackView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16)
        ])
    }
    
    // MARK: - 데이터 바인딩
    
    private func applyInquiry() {
        // Inquiry 구조체 필드명에 맞게 수정
        titleLabel.text = inquiry.title
        contentTextView.text = inquiry.content
        
        if let answer = inquiry.answer, !answer.isEmpty {
            answerTextView.text = answer
            answerPlaceholderLabel.isHidden = true
            answerButton.setTitle("답변 수정", for: .normal)
        } else {
            answerTextView.text = ""
            answerPlaceholderLabel.isHidden = false
            answerButton.setTitle("답변 등록", for: .normal)
        }
    }
    
    // MARK: - UITextViewDelegate
    
    func textViewDidChange(_ textView: UITextView) {
        if textView == answerTextView {
            answerPlaceholderLabel.isHidden = !textView.text.isEmpty
        }
    }
    
    // MARK: - 답변 저장 버튼
    
    @IBAction func answerButtonTapped(_ sender: UIButton) {
        // 1. 텍스트 정리
        let rawText = answerTextView.text ?? ""
        let trimmed = rawText.trimmingCharacters(in: .whitespacesAndNewlines)
        let newAnswer: String? = trimmed.isEmpty ? nil : trimmed
        
        // 2. 기존 inquiry의 정보로 새 Inquiry 생성
        //    ❗ 여기 init 파라미터는 네가 AddInquiry에서 쓰는 것과 똑같이 맞춰야 함
        let updated = Inquiry(
            title: inquiry.title,
            content: inquiry.content,
            answer: newAnswer,
            createdAt: inquiry.createdAt
        )
        
        // 3. DataManager에 갱신 요청
        DataManager.shared.updateInquiry(updated)
        
        // 4. 현재 화면이 들고 있는 값도 갱신해 두기
        inquiry = updated
        
        // 5. 알림 + 뒤로
        showAlert(title: "완료", message: "답변이 저장되었습니다.") { _ in
            self.navigationController?.popViewController(animated: true)
        }
    }

    
    private func showAlert(title: String,
                           message: String,
                           handler: ((UIAlertAction) -> Void)? = nil) {
        let alert = UIAlertController(title: title,
                                      message: message,
                                      preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "확인", style: .default, handler: handler))
        present(alert, animated: true)
    }
    @IBAction func saveAnswerTapped(_ sender: UIButton) {
        // 스토리보드가 아직 이 액션을 바라보고 있어서
        // 실제 로직이 있는 함수로 넘겨버리기
        answerButtonTapped(sender)
    }
}


