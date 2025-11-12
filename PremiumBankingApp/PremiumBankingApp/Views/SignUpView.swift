import SwiftUI

struct SignUpView: View {
    @State private var id = ""
    @State private var email = ""

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Crea tu cuenta")
                .font(.largeTitle)
                .fontWeight(.bold)

            StandardInputField(text: $id, placeholder: "Cédula de Ciudadanía")
            StandardInputField(text: $email, placeholder: "Correo Electrónico")

            Spacer()

            NavigationLink(destination: VerificationCodeView(flow: .registration)) {
                 Text("Continuar")
                    .font(.headline)
                    .foregroundColor(.white)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.theme.primary)
                    .cornerRadius(10)
            }
        }
        .padding()
        .navigationBarHidden(true)
    }
}

struct SignUpView_Previews: PreviewProvider {
    static var previews: some View {
        SignUpView()
    }
}
