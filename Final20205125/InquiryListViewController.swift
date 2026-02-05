import UIKit

class InquiryListViewController: UITableViewController {
    
    private var inquiries: [Inquiry] {
        return DataManager.shared.inquiries
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        title = "문의사항"
        
        // 오른쪽 상단 + 버튼
        navigationItem.rightBarButtonItem = UIBarButtonItem(
            barButtonSystemItem: .add,
            target: self,
            action: #selector(addButtonTapped)
        )
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        tableView.reloadData()
    }
    
    @objc private func addButtonTapped() {
        // 문의 작성 화면으로 이동 (Segue는 뒤에서 연결)
        performSegue(withIdentifier: "showAddInquiry", sender: nil)
    }
    
    // MARK: - Table view data source
    
    override func tableView(_ tableView: UITableView,
                            numberOfRowsInSection section: Int) -> Int {
        return inquiries.count
    }
    
    override func tableView(_ tableView: UITableView,
                            cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "InquiryCell",
                                                 for: indexPath)
        let inquiry = inquiries[indexPath.row]
        
        cell.textLabel?.text = inquiry.title
        cell.detailTextLabel?.text = (inquiry.answer == nil || inquiry.answer?.isEmpty == true)
            ? "미답변"
            : "답변 완료"
        
        cell.accessoryType = .disclosureIndicator
        return cell
    }
    
    override func tableView(_ tableView: UITableView,
                            didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        
        let inquiry = inquiries[indexPath.row]
        performSegue(withIdentifier: "showInquiryDetail", sender: inquiry)
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "showInquiryDetail",
           let dest = segue.destination as? InquiryDetailViewController,
           let inquiry = sender as? Inquiry {
            dest.inquiry = inquiry
        }
    }
    override func tableView(_ tableView: UITableView,
                            commit editingStyle: UITableViewCell.EditingStyle,
                            forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            // 1. 확인 알림창 띄우기
            let alert = UIAlertController(
                title: "문의 삭제",
                message: "정말 이 문의를 삭제하시겠어요?",
                preferredStyle: .alert
            )
            
            let cancelAction = UIAlertAction(title: "취소", style: .cancel, handler: nil)
            
            let deleteAction = UIAlertAction(title: "삭제", style: .destructive) { _ in
                // 2. 실제 데이터 삭제
                DataManager.shared.removeInquiry(at: indexPath.row)
                
                // 3. 테이블 뷰에서 해당 행 삭제 애니메이션
                tableView.deleteRows(at: [indexPath], with: .automatic)
            }
            
            alert.addAction(cancelAction)
            alert.addAction(deleteAction)
            
            present(alert, animated: true)
        }
    }

}
