
//networkservice-> userrepository -> usecase -> viewmodel -> view

import Foundation

protocol NetworlServiceProtocal {
    func fetchData<T:Decodable>(endpoint:URL) async throws -> T
}
