import Foundation

class DataManager {
    // 싱글톤 인스턴스
    static let shared = DataManager()
    
    private init() {
        load()
    }
    
    // UserDefaults 키
    private let reservationKey = "reservations"
    private let inquiryKey = "inquiries"
    
    // 외부에서는 읽기만 가능 (배열 자체 교체는 막음)
    private(set) var reservations: [Reservation] = []
    private(set) var inquiries: [Inquiry] = []
    
    // MARK: - Reservation Methods
    
    func addReservation(_ reservation: Reservation) {
        reservations.append(reservation)
        save()
    }
    
    func removeReservation(at index: Int) {
        guard reservations.indices.contains(index) else { return }
        reservations.remove(at: index)
        save()
    }
    
    // MARK: - Inquiry Methods
    
    func addInquiry(_ inquiry: Inquiry) {
        inquiries.append(inquiry)
        save()
    }
    
    /// ✅ Inquiry 구조를 건드리지 않고, 같은 문의를 찾아서 통째로 교체
    func updateInquiry(_ inquiry: Inquiry) {
        // title + content + createdAt 이 같은 항목을 같은 문의라고 보고 갱신
        if let index = inquiries.firstIndex(where: {
            $0.title == inquiry.title &&
            $0.content == inquiry.content &&
            $0.createdAt == inquiry.createdAt
        }) {
            inquiries[index] = inquiry
            save()
        } else {
            print("⚠️ updateInquiry: 일치하는 문의를 찾지 못했습니다.")
        }
    }
    
    func removeInquiry(at index: Int) {
        guard inquiries.indices.contains(index) else { return }
        inquiries.remove(at: index)
        save()
    }
    
    // MARK: - Save & Load
    
    private func save() {
        let encoder = JSONEncoder()
        
        // 예약 저장
        if let data = try? encoder.encode(reservations) {
            UserDefaults.standard.set(data, forKey: reservationKey)
        }
        
        // 문의 저장
        if let data = try? encoder.encode(inquiries) {
            UserDefaults.standard.set(data, forKey: inquiryKey)
        }
    }
    
    private func load() {
        let decoder = JSONDecoder()
        
        // 예약 불러오기
        if let data = UserDefaults.standard.data(forKey: reservationKey),
           let saved = try? decoder.decode([Reservation].self, from: data) {
            reservations = saved
        }
        
        // 문의 불러오기
        if let data = UserDefaults.standard.data(forKey: inquiryKey),
           let saved = try? decoder.decode([Inquiry].self, from: data) {
            inquiries = saved
        }
    }
}
