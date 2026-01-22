

import Foundation

enum LoadingState {
    case idle
    case loading
    case loaded([User])
    case error(String)
}
