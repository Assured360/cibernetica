import SwiftUI

struct CreateKeysView: View {
    @State private var password = ""
    @State private var confirmPassword = ""
    @State private var pin = ""

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Crea tus claves")
                .font(.largeTitle)
                .fontWeight(.bold)

            Text("Contraseña de Acceso")
                .font(.title2)
                .fontWeight(.bold)

            SecureInputField(text: $password, placeholder: "Crear Contraseña")
            Text("Mínimo 8 caracteres, 1 mayúscula y 1 número.")
                .font(.footnote)
                .foregroundColor(.gray)

            SecureInputField(text: $confirmPassword, placeholder: "Confirmar Contraseña")

            Divider().padding(.vertical)

            Text("PIN de Transacciones")
                .font(.title2)
                .fontWeight(.bold)

            SecureInputField(text: $pin, placeholder: "Crear PIN de 4 dígitos")
                .keyboardType(.numberPad)

            Text("Lo usarás para autorizar compras y transferencias.")
                .font(.footnote)
                .foregroundColor(.gray)

            Spacer()

            PrimaryButton(title: "Continuar", action: {
                // Handle continue action
            })
        }
        .padding()
    }
}

struct CreateKeysView_Previews: PreviewProvider {
    static var previews: some View {
        CreateKeysView()
    }
}
