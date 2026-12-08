import Foundation

public protocol CreatePostUseCase {
    func execute(post: Post, image: [ImageUpload]?) async throws -> Int
}

public final class CreatePostUseCaseImpl: CreatePostUseCase {
    private let repository: SocialRepository
    
    public init(repository: SocialRepository) {
        self.repository = repository
    }
    
    public func execute(post: Post, image: [ImageUpload]?) async throws -> Int {
        return try await repository.createPost(post: post, image: image)
    }
}
