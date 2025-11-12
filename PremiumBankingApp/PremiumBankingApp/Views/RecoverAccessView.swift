import SwiftUI

struct RecoverAccessView: View {
    @State private var emailOrId = ""

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Recupera tu acceso")
                .font(.largeTitle)
                .fontWeight(.bold)

            Text("Ingresa tu correo o cédula para recibir un código de verificación.")
                .font(.subheadline)
                .foregroundColor(.gray)

            StandardInputField(text: $emailOrId, placeholder: "Correo electrónico o Cédula")

            NavigationLink(destination: VerificationCodeView(flow: .passwordRecovery)) {
                 Text("Enviar código")
                    .font(.headline)
                    .foregroundColor(.white)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.theme.primary)
                    .cornerRadius(10)
            }

            Spacer()

            Button(action: {
                // Handle navigation back to login
            }) {
                Text("Volver a inicio de sesión")
                    .foregroundColor(Color.theme.accent)
            }
            .frame(maxWidth: .infinity, alignment: .center)
        }
        .padding()
        .navigationBarHidden(true)
    }
}

struct RecoverAccessView_Previews: PreviewProvider {
    static var previews: some View {
        RecoverAccessView()
    }
}
