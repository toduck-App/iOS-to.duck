import Foundation

public protocol MyPageRepository {
    func fetchNickname() async throws -> String
    func updateNickname(nickname: String) async throws
    func updateProfileImage(image: ImageUpload?) async throws
}
