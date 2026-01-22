

import Foundation

import XCTest
@testable import ApplicationSample


//Make sure json should be from bundle.
//use it as a object insted of direct json.
//needs to add teardown and initial setup.

final class UserRepositoryTests: XCTestCase {
    
    
    
    var mockRepo: MockUserRepository!
    var useCase: FetchUserUseCase!
    var viewModel: UserViewModel!
    
    
    func loadJSONFromBundle(fileName: String) throws -> Data {
        let bundle = Bundle(for: UserRepositoryTests.self)
        
        guard let url = bundle.url(forResource: fileName, withExtension: "json") else {
            XCTFail("Missing file: \(fileName).json")
            throw NSError()
        }
        
        return try Data(contentsOf: url)
    }
    
    @MainActor override func setUp() {
        super.setUp()
        mockRepo = MockUserRepository()
        useCase = FetchUserUseCase(userRepository: mockRepo)
        viewModel = UserViewModel(fetchUsecase: useCase)
    }
    
    func test_fetchUsers_success() async throws {
        // Given
        let mockService = MockNetworkService()
        let repository = UserRepository(networkSerivice: mockService)
        
        
        let json = try loadJSONFromBundle(fileName: "users")
        
        //        let json = """
        //        [
        //            {
        //                "id": 1,
        //                "name": "John",
        //                "email": "john@test.com"
        //            }
        //        ]
        //        """
        mockService.mockData = json
        
        // When
        let users = try await repository.fetchUsers()
        
        // Then
        XCTAssertEqual(users.count, 1)
        XCTAssertEqual(users.first?.name, "John")
    }
    
    func test_fetchUsers_failure() async {
        // Given
        let mockService = MockNetworkService()
        mockService.shouldThrowError = true
        let repository = UserRepository(networkSerivice: mockService)
        
        
        // When / Then
        do {
            _ = try await repository.fetchUsers()
            XCTFail("Expected fetchUsers() to throw an error")
        } catch {
            XCTAssertTrue(true) // Error was thrown as expected
        }
    }
    
    
    override func tearDown() {
        mockRepo = nil
        useCase = nil
        viewModel = nil
        super.tearDown()
    }
}
