
import SwiftUI

struct ContentView: View {
    
    let viewmodelInstance: UserViewModel


    init(userViewModel: UserViewModel) {
        self.viewmodelInstance = userViewModel
    }

    var body: some View {
        VStack {
            switch(viewmodelInstance.loadingstatus) {
            case .idle:
                Text("User data will be loading")
            case .loading:
                Text("data loading")
                ProgressView("Loading users...")
            case .loaded(let users):
                VStack {
                    List(users) { user in
                        Text(user.name)
                    }
                }
            case .error(let errorMessage):
                Text("Failed with the error: \(errorMessage)")
            }
        }
        .task {
            await self.viewmodelInstance.loadUsers()
            
        }
    }
}
