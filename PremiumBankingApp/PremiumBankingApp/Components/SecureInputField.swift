import SwiftUI

struct SecureInputField: View {
    @Binding var text: String
    let placeholder: String

    var body: some View {
        SecureField(placeholder, text: $text)
            .padding()
            .background(Color.gray.opacity(0.2))
            .cornerRadius(10)
    }
}

struct SecureInputField_Previews: PreviewProvider {
    static var previews: some View {
        SecureInputField(text: .constant(""), placeholder: "Password")
            .padding()
    }
}
