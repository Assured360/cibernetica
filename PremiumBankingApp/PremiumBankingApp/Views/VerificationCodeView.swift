import SwiftUI

struct VerificationCodeView: View {
    enum Flow {
        case passwordRecovery
        case registration
    }

    @State private var code = ""
    let flow: Flow
    let phoneNumber: String = "+1******1234"

    var body: some View {
        VStack {
            Text("Código de Verificación")
                .font(.largeTitle)
                .fontWeight(.bold)
                .padding(.bottom, 10)

            Text("Introduce el código de 6 dígitos que enviamos a \\(phoneNumber).")
                .font(.subheadline)
                .foregroundColor(.gray)
                .multilineTextAlignment(.center)
                .padding(.horizontal)

            // This is a simplified representation of the 6-digit input
            TextField("------", text: $code)
                .font(.system(size: 30, design: .monospaced))
                .multilineTextAlignment(.center)
                .keyboardType(.numberPad)
                .padding()

            Text("Código incorrecto. Te quedan 2 intentos.")
                .foregroundColor(.red)
                .font(.footnote)

            Button(action: {
                // Handle resend code
            }) {
                Text("Reenviar código")
                    .foregroundColor(Color.theme.accent)
            }
            .padding(.top, 20)

            Spacer()

            if flow == .registration {
                NavigationLink(destination: CreateKeysView()) {
                     Text("Verificar")
                        .font(.headline)
                        .foregroundColor(.white)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.theme.primary)
                        .cornerRadius(10)
                }
            } else {
                NavigationLink(destination: CreateNewPasswordView()) {
                     Text("Verificar")
                        .font(.headline)
                        .foregroundColor(.white)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.theme.primary)
                        .cornerRadius(10)
                }
            }

        }
        .padding()
        .navigationBarHidden(true)
    }
}

struct VerificationCodeView_Previews: PreviewProvider {
    static var previews: some View {
        VerificationCodeView(flow: .registration)
    }
}
