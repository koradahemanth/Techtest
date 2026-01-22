

import Foundation

protocol FetchUserUsecaseProtocal {
    
    func execute() async throws -> [User]
}
