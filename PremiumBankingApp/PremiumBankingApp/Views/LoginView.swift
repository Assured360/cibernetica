import SwiftUI

struct LoginView: View {
    @EnvironmentObject var viewModel: LoginViewModel

    var body: some View {
        VStack(spacing: 20) {
            Text("Welcome Back")
                .font(.largeTitle)
                .fontWeight(.bold)

            StandardInputField(text: $viewModel.username, placeholder: "Username")
            SecureInputField(text: $viewModel.password, placeholder: "Password")

            if let errorMessage = viewModel.errorMessage {
                Text(errorMessage)
                    .foregroundColor(.red)
            }

            if viewModel.isLocked {
                Text("Cuenta bloqueada temporalmente. Intenta en 15 minutos")
                    .foregroundColor(.red)
            }

            PrimaryButton(title: "Sign In", action: {
                viewModel.login()
            })

            HStack {
                NavigationLink(destination: RecoverAccessView()) {
                    Text("Forgot Password?")
                        .foregroundColor(Color.theme.accent)
                }

                Spacer()

                NavigationLink(destination: SignUpView()) {
                    Text("Register")
                        .foregroundColor(Color.theme.accent)
                }
            }
        }
        .padding()
    }
}

struct LoginView_Previews: PreviewProvider {
    static var previews: some View {
        LoginView()
            .environmentObject(LoginViewModel())
    }
}
