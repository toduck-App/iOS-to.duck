import TDDomain
import Foundation

public struct MyPageRepositoryImpl: MyPageRepository {
    private let service: MyPageService
    private let awsService: AwsService
    
    public init(service: MyPageService, awsService: AwsService) {
        self.service = service
        self.awsService = awsService
    }
    
    public func fetchNickname() async throws -> String {
        try await service.fetchNickname()
    }
    
    public func updateNickname(nickname: String) async throws {
        try await service.updateNickname(nickname: nickname)
    }
    
    public func updateProfileImage(image: ImageUpload?) async throws {
        var imageUrl: String?
        if let image {
            imageUrl = try await awsService.uploadImage(image)
        }
        
        try await service.updateProfileImage(url: imageUrl)
    }
    
}
