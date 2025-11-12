import SwiftUI

struct StandardInputField: View {
    @Binding var text: String
    let placeholder: String

    var body: some View {
        TextField(placeholder, text: $text)
            .padding()
            .background(Color.gray.opacity(0.2))
            .cornerRadius(10)
    }
}

struct StandardInputField_Previews: PreviewProvider {
    static var previews: some View {
        StandardInputField(text: .constant(""), placeholder: "Username")
            .padding()
    }
}
