import SwiftUI

struct DashboardView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // Header
                HStack {
                    Text("Hola, Nicolás")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    Spacer()
                    Image(systemName: "person.circle.fill")
                        .font(.largeTitle)
                }

                // Savings Account Card
                VStack(alignment: .leading, spacing: 10) {
                    HStack {
                        VStack(alignment: .leading) {
                            Text("Cuenta de Ahorros")
                                .font(.headline)
                            Text("**** 1234")
                                .font(.subheadline)
                                .foregroundColor(.gray)
                        }
                        Spacer()
                        Image(systemName: "dollarsign.circle.fill")
                            .font(.largeTitle)
                            .foregroundColor(Color.theme.primary)
                    }
                    Text("Saldo Actual")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                    Text("$ 1.200.000 COP")
                        .font(.title)
                        .fontWeight(.bold)
                }
                .padding()
                .background(Color.white)
                .cornerRadius(10)
                .shadow(radius: 5)

                // Premium Credit Card
                VStack(alignment: .leading, spacing: 10) {
                    HStack {
                        VStack(alignment: .leading) {
                            Text("Tarjeta de Crédito Premium")
                                .font(.headline)
                            Text("**** 5678")
                                .font(.subheadline)
                                .foregroundColor(.gray)
                        }
                        Spacer()
                        Image(systemName: "creditcard.fill")
                            .font(.largeTitle)
                            .foregroundColor(Color.theme.accent)
                    }
                    HStack {
                        VStack(alignment: .leading) {
                            Text("Saldo a pagar")
                                .font(.subheadline)
                                .foregroundColor(.gray)
                            Text("$ 4.500.000 COP")
                                .font(.title)
                                .fontWeight(.bold)
                        }
                        Spacer()
                        VStack(alignment: .trailing) {
                            Text("Próximo pago")
                                .font(.subheadline)
                                .foregroundColor(.gray)
                            Text("15 de Jul")
                                .font(.headline)
                        }
                    }
                }
                .padding()
                .background(Color.white)
                .cornerRadius(10)
                .shadow(radius: 5)

                // Quick Actions
                VStack(alignment: .leading) {
                    Text("Acciones Rápidas")
                        .font(.headline)
                    HStack(spacing: 20) {
                        QuickAction(icon: "arrow.right.arrow.left", label: "Transferir")
                        QuickAction(icon: "doc.text.fill", label: "Pagar Servicios")
                        QuickAction(icon: "creditcard.fill", label: "Recargar")
                    }
                }
                .padding()

            }
            .padding()
        }
    }
}

struct QuickAction: View {
    let icon: String
    let label: String

    var body: some View {
        VStack {
            Image(systemName: icon)
                .font(.largeTitle)
                .foregroundColor(Color.theme.primary)
                .frame(width: 80, height: 80)
                .background(Color.theme.primary.opacity(0.1))
                .cornerRadius(40)
            Text(label)
                .font(.caption)
        }
    }
}


struct DashboardView_Previews: PreviewProvider {
    static var previews: some View {
        DashboardView()
    }
}
