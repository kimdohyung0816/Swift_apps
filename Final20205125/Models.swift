import Foundation

struct Reservation: Codable {
    var id: UUID = UUID()      // 각 예약을 구분하기 위한 고유 ID
    var name: String           // 이름
    var email: String          // 이메일
    var phone: String          // 전화번호
    var date: Date             // 예약한 날짜/시간
    var roomName: String       // 연습실 이름 (연습실1, 연습실2 등)
    var durationHours: Int     // 사용 시간 (예: 3시간)
}

struct Inquiry: Codable {
    var id: UUID = UUID()
    var title: String          // 문의 제목
    var content: String        // 문의 내용
    var answer: String?        // 답변 (처음엔 nil)
    var createdAt: Date        // 문의 작성 시간
}
