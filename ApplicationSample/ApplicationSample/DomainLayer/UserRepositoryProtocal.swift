
import Foundation


protocol UserRepositoryProtocal{
    func fetchUsers() async throws  -> [User]
}
