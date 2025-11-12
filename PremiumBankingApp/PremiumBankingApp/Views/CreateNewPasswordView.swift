import SwiftUI

struct CreateNewPasswordView: View {
    @State private var newPassword = ""
    @State private var confirmPassword = ""

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Crea tu nueva contraseña")
                .font(.largeTitle)
                .fontWeight(.bold)

            SecureInputField(text: $newPassword, placeholder: "Nueva Contraseña")
            Text("Debe contener al menos 8 caracteres, una mayúscula, un número y un símbolo.")
                .font(.footnote)
                .foregroundColor(.gray)

            SecureInputField(text: $confirmPassword, placeholder: "Confirmar Nueva Contraseña")

            Spacer()

            PrimaryButton(title: "Actualizar", action: {
                // Handle password update
            })
        }
        .padding()
    }
}

struct CreateNewPasswordView_Previews: PreviewProvider {
    static var previews: some View {
        CreateNewPasswordView()
    }
}
