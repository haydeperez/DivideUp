//PerfilUsuarioView.swift
import SwiftUI
import SwiftData

@Model
final class MetodoPago: Identifiable {
    @Attribute(.unique) var id: UUID
    var nombre: String

    init(id: UUID = UUID(), nombre: String) {
        self.id = id
        self.nombre = nombre
    }
}

struct PerfilUsuarioView: View {
    @Environment(\.dismiss) var dismiss
    @State private var mostrarSelectorPago = false
    @State private var irALogin = false
    @State private var metodoPagoSeleccionado: MetodoPago?

    @Query private var metodosPago: [MetodoPago]

    var body: some View {
        NavigationStack {
            VStack(spacing: 30) {
                VStack(spacing: 10) {
                    Image(systemName: "person.crop.circle.fill")
                        .resizable()
                        .frame(width: 100, height: 100)
                        .foregroundColor(.blue)

                    Text("Oscar Gonzalez")
                        .font(.title)
                        .bold()

                    Text("oscar@example.com")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }

                Divider().padding(.horizontal)

                VStack(spacing: 10) {
                    Text("Método de pago actual")
                        .font(.headline)

                    if let metodoPago = metodoPagoSeleccionado {
                        Text(metodoPago.nombre)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    } else {
                        Text("No hay método seleccionado")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }

                    Button(action: { mostrarSelectorPago = true }) {
                        Text("Administrar métodos de pago")
                            .font(.subheadline)
                            .foregroundColor(.blue)
                            .padding(.horizontal, 20)
                            .padding(.vertical, 8)
                            .background(Color(.systemGray6))
                            .cornerRadius(10)
                    }
                }

                Spacer()

                Button(role: .destructive) {
                    irALogin = true
                } label: {
                    Text("Cerrar sesión")
                        .bold()
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.red)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
                .padding(.horizontal)
            }
            .padding()
            .navigationTitle("Perfil")
            .sheet(isPresented: $mostrarSelectorPago) {
                SelectorMetodoPagoView(seleccion: $metodoPagoSeleccionado)
            }
            .navigationDestination(isPresented: $irALogin) {
                LoginView()
            }
        }
    }
}
