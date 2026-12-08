import Foundation

/// 서버(S3)에 업로드할 이미지 한 장을 표현합니다.
public struct ImageUpload: Equatable {
    public let fileName: String
    public let imageData: Data

    public init(fileName: String, imageData: Data) {
        self.fileName = fileName
        self.imageData = imageData
    }

    /// UUID 기반의 `.jpg` 파일명을 자동으로 생성합니다.
    public init(jpegData: Data) {
        self.init(fileName: "\(UUID().uuidString).jpg", imageData: jpegData)
    }
}
