import Foundation

class LoginViewModel: ObservableObject {
    @Published var username = ""
    @Published var password = ""
    @Published var errorMessage: String?
    @Published var isLocked = false
    @Published var isAuthenticated = false

    func login() {
        // Mock login logic
        if username == "test" && password == "password" {
            errorMessage = nil
            isLocked = false
            isAuthenticated = true
        } else if username == "locked" {
            errorMessage = nil
            isLocked = true
            isAuthenticated = false
        } else {
            errorMessage = "Usuario o contraseña incorrectos. Inténtalo de nuevo."
            isLocked = false
            isAuthenticated = false
        }
    }
}
