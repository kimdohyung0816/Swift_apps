\# Final20205125 - 연습실 예약 \& 문의(Q\&A) iOS 앱



연습실을 원하는 날짜/시간에 예약하고, 예약 내역을 확인/삭제할 수 있으며,

문의사항(Q\&A)을 등록하고 상세 내용을 확인할 수 있는 iOS 앱입니다.



\- 제작자: 김도형 (20205125)

\- 개발 환경: Xcode / Swift / UIKit



---



\## 주요 기능



\### 1) 연습실 예약

\- 연습실(예: 연습실 1/2) 선택 후 예약 폼으로 이동

\- 이름/이메일/전화번호 입력

\- 날짜 선택 + 시간 슬롯(세그먼트) 선택

\- 예약 완료 시 저장 처리



\### 2) 예약 확인 / 삭제

\- 예약 목록을 테이블로 확인

\- 필요 시 예약 삭제 가능



\### 3) 문의사항(Q\&A)

\- 문의 목록 확인

\- + 버튼으로 문의 작성 화면 이동

\- 문의 상세 화면 확인

\- 스와이프 삭제(삭제 확인 Alert 포함)



---



\## 데이터 저장 방식

\- `UserDefaults`에 `Codable` 모델을 저장/로드하는 방식으로 데이터 유지

\- 예약/문의 데이터는 앱 재실행 후에도 유지됩니다.



---



\## 사용 기술

\- Swift

\- UIKit

\- Storyboard (Main.storyboard 등)

\- UserDefaults + Codable (간단한 로컬 저장)



---



\## 실행 방법 (How to Run)

1\. Xcode에서 프로젝트 열기  

&nbsp;  - `Final20205125.xcodeproj` 를 더블 클릭하여 열기

2\. 시뮬레이터 또는 실제 기기 선택

3\. `Run (⌘R)` 실행



---



\## 폴더 구조 (요약)

\- `Final20205125.xcodeproj/` : Xcode 프로젝트 설정

\- `Final20205125/` : Swift 소스 및 리소스

&nbsp; - `DataManager.swift` : 예약/문의 저장 로직

&nbsp; - `Models.swift` : Reservation / Inquiry 모델

&nbsp; - `Reservation\*ViewController.swift` : 예약 관련 화면

&nbsp; - `Inquiry\*ViewController.swift` : 문의 관련 화면

&nbsp; - `Main.storyboard` : UI 구성



