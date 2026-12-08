import Foundation

public protocol CreateDiaryUseCase {
    func execute(diary: Diary, image: [ImageUpload]?) async throws
}

final class CreateDiaryUseCaseImpl: CreateDiaryUseCase {
    private let repository: DiaryRepository

    init(repository: DiaryRepository) {
        self.repository = repository
    }

    func execute(
        diary: Diary,
        image: [ImageUpload]?
    ) async throws {
        try await repository.createDiary(diary: diary, image: image)
    }
}
