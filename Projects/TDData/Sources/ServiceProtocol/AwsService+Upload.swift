import Foundation
import TDDomain

public extension AwsService {
    /// Presigned URL 발급 → 이미지 업로드 후, 업로드된 파일의 URL을 반환합니다.
    func uploadImage(_ image: ImageUpload) async throws -> String {
        let urls = try await requestPresignedUrl(fileName: image.fileName)
        try await requestUploadImage(url: urls.presignedUrl, data: image.imageData)
        return urls.fileUrl.absoluteString
    }

    /// 여러 장의 이미지를 순서대로 업로드하고, 입력 순서와 동일한 URL 배열을 반환합니다.
    func uploadImages(_ images: [ImageUpload]) async throws -> [String] {
        var imageUrls: [String] = []
        for image in images {
            imageUrls.append(try await uploadImage(image))
        }
        return imageUrls
    }
}
