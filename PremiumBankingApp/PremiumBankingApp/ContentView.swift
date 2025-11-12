import SwiftUI

struct ContentView: View {
    @StateObject private var loginViewModel = LoginViewModel()

    var body: some View {
        if loginViewModel.isAuthenticated {
            DashboardView()
        } else {
            NavigationView {
                LoginView()
            }
            .environmentObject(loginViewModel)
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
