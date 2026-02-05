import UIKit

class AddInquiryViewController: UIViewController, UITextViewDelegate {
    
    @IBOutlet weak var titleLabel: UILabel!          // "제목" 라벨
    @IBOutlet weak var contentLabel: UILabel!        // "내용" 라벨
    
    @IBOutlet weak var titleTextField: UITextField!
    @IBOutlet weak var contentTextView: UITextView!
    @IBOutlet weak var saveButton: UIButton!
    
    // TextView용 플레이스홀더 라벨
    private let contentPlaceholderLabel = UILabel()
    
    // 폼 전체를 감싸는 스택뷰 (코드로만 생성)
    private let formStackView = UIStackView()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        title = "문의 작성"
        navigationItem.largeTitleDisplayMode = .never
        
        setupUI()
        setupLayout()
    }
    
    // MARK: - UI 세팅 (색/둥근모서리/폰트 등)
    
    private func setupUI() {
        view.backgroundColor = .systemGroupedBackground
        
        // 라벨 폰트 살짝 강조
        titleLabel.font = .systemFont(ofSize: 17, weight: .semibold)
        contentLabel.font = .systemFont(ofSize: 17, weight: .semibold)
        
        // 🔹 제목 텍스트필드 카드 스타일
        titleTextField.borderStyle = .none
        titleTextField.backgroundColor = .white
        titleTextField.layer.cornerRadius = 12
        titleTextField.layer.masksToBounds = true
        titleTextField.layer.shadowColor = UIColor.black.cgColor
        titleTextField.layer.shadowOpacity = 0.05
        titleTextField.layer.shadowOffset = CGSize(width: 0, height: 2)
        titleTextField.layer.shadowRadius = 4
        titleTextField.placeholder = "제목을 입력하세요"
        
        // 왼쪽 패딩 직접 추가
        let paddingView = UIView(frame: CGRect(x: 0, y: 0, width: 10, height: 0))
        titleTextField.leftView = paddingView
        titleTextField.leftViewMode = .always
        
        // 🔹 내용 텍스트뷰 카드 스타일
        contentTextView.backgroundColor = .white
        contentTextView.layer.cornerRadius = 12
        contentTextView.layer.shadowColor = UIColor.black.cgColor
        contentTextView.layer.shadowOpacity = 0.05
        contentTextView.layer.shadowOffset = CGSize(width: 0, height: 2)
        contentTextView.layer.shadowRadius = 4
        contentTextView.textContainerInset = UIEdgeInsets(top: 12, left: 10,
                                                          bottom: 12, right: 10)
        contentTextView.font = .systemFont(ofSize: 15)
        
        // 🔹 TextView 플레이스홀더
        contentPlaceholderLabel.text = "문의 내용을 자세히 입력해주세요"
        contentPlaceholderLabel.textColor = .placeholderText
        contentPlaceholderLabel.font = .systemFont(ofSize: 14)
        contentPlaceholderLabel.translatesAutoresizingMaskIntoConstraints = false
        
        contentTextView.addSubview(contentPlaceholderLabel)
        NSLayoutConstraint.activate([
            contentPlaceholderLabel.topAnchor.constraint(equalTo: contentTextView.topAnchor, constant: 16),
            contentPlaceholderLabel.leadingAnchor.constraint(equalTo: contentTextView.leadingAnchor, constant: 14)
        ])
        
        contentTextView.delegate = self
        contentPlaceholderLabel.isHidden = !contentTextView.text.isEmpty
        
        // 🔹 등록 버튼 스타일
        saveButton.layer.cornerRadius = 12
        saveButton.backgroundColor = .systemBlue
        saveButton.setTitle("문의 등록", for: .normal)
        saveButton.setTitleColor(.white, for: .normal)
        saveButton.titleLabel?.font = .systemFont(ofSize: 16, weight: .semibold)
    }
    
    // MARK: - 레이아웃: StackView로 여백 정리
    
    private func setupLayout() {
        // 오토레이아웃 수동 설정을 위해 false
        [titleLabel, titleTextField, contentLabel, contentTextView, saveButton].forEach {
            $0?.translatesAutoresizingMaskIntoConstraints = false
        }
        
        // 스토리보드에서 올려둔 위치에서 제거하고,
        // 스택뷰 안에 다시 넣어서 간격을 코드로 관리
        titleLabel.removeFromSuperview()
        titleTextField.removeFromSuperview()
        contentLabel.removeFromSuperview()
        contentTextView.removeFromSuperview()
        saveButton.removeFromSuperview()
        
        // 스택뷰 기본 설정
        formStackView.axis = .vertical
        formStackView.alignment = .fill
        formStackView.distribution = .fill
        formStackView.spacing = 8              // 기본 간격
        formStackView.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(formStackView)
        
        // 스택뷰에 순서대로 추가
        formStackView.addArrangedSubview(titleLabel)
        formStackView.addArrangedSubview(titleTextField)
        formStackView.addArrangedSubview(contentLabel)
        formStackView.addArrangedSubview(contentTextView)
        formStackView.addArrangedSubview(saveButton)
        
        // 내용 박스 높이
        contentTextView.heightAnchor.constraint(equalToConstant: 200).isActive = true
        
        // 구간별 커스텀 간격
        formStackView.setCustomSpacing(4, after: titleLabel)        // "제목" ↔ 제목 칸
        formStackView.setCustomSpacing(16, after: titleTextField)   // 제목 칸 ↔ "내용"
        formStackView.setCustomSpacing(24, after: contentTextView)  // 내용 칸 ↔ 버튼
        
        // 스택뷰를 화면에 배치 (위/양옆 여백)
        NSLayoutConstraint.activate([
            formStackView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 24),
            formStackView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            formStackView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16)
            // 필요하면 아래도 추가 가능
            // formStackView.bottomAnchor.constraint(lessThanOrEqualTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -24)
        ])
    }
    
    // MARK: - UITextViewDelegate
    
    func textViewDidChange(_ textView: UITextView) {
        contentPlaceholderLabel.isHidden = !textView.text.isEmpty
    }
    
    // MARK: - 저장 버튼 액션 (기존 로직 유지)
    
    @IBAction func saveButtonTapped(_ sender: UIButton) {
        guard let title = titleTextField.text, !title.isEmpty,
              let content = contentTextView.text, !content.isEmpty else {
            showAlert(title: "입력 오류", message: "제목과 내용을 모두 입력해주세요.")
            return
        }
        
        let newInquiry = Inquiry(
            title: title,
            content: content,
            answer: nil,
            createdAt: Date()
        )
        
        DataManager.shared.addInquiry(newInquiry)
        
        showAlert(title: "등록 완료", message: "문의가 등록되었습니다.") { _ in
            self.navigationController?.popViewController(animated: true)
        }
    }
    
    // MARK: - Alert 공통 함수
    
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
