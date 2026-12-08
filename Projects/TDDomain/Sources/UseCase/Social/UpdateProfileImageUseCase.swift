import Foundation

public protocol UpdateProfileImageUseCase {
    func execute(image: ImageUpload?) async throws
}

public final class UpdateProfileImageUseCaseImpl: UpdateProfileImageUseCase {
    private let repository: MyPageRepository

    public init(repository: MyPageRepository) {
        self.repository = repository
    }

    public func execute(image: ImageUpload?) async throws {
        try await repository.updateProfileImage(image: image)
    }
}
