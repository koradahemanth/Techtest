
import Foundation

enum APIError:Error,Equatable {
    case noData
    case invalidUrl
    case serverError(Int)
    case decodeFailure
    case networkError(String)
}
