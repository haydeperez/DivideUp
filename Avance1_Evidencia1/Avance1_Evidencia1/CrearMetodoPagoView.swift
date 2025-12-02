//CrearMetodoPagoView.swift

import SwiftUI
import SwiftData

struct CrearMetodoPagoView: View {
    @Environment(\.dismiss) var dismiss
    @Environment(\.modelContext) private var modelContext

    var onGuardar: () -> Void
    @State private var nuevoMetodo: String = ""

    var body: some View {
        VStack(spacing: 20) {
            TextField("Ingresa el nuevo método de pago", text: $nuevoMetodo)
                .textFieldStyle(.roundedBorder)
                .padding()

            Button("Guardar") {
                guard !nuevoMetodo.isEmpty else { return }
                let metodo = MetodoPago(nombre: nuevoMetodo)
                modelContext.insert(metodo)
                onGuardar()
                dismiss()
            }
            .disabled(nuevoMetodo.isEmpty)
            .padding()
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(8)

            Spacer()
        }
        .padding()
        .navigationTitle("Nuevo método de pago")
    }
}
