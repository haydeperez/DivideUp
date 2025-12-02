//FormularioGastoView

import SwiftUI

struct FormularioGastoView: View {
    @Environment(\.dismiss) var dismiss
    var gastoExistente: Gasto? = nil
    var onGuardar: (Gasto) -> Void

    @State private var nombre = ""
    @State private var monto = ""
    @State private var fecha = Date()

    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Detalles de la suscripción")) {
                    TextField("Nombre", text: $nombre)
                    TextField("Monto", text: $monto)
                        .keyboardType(.decimalPad)
                    DatePicker("Fecha", selection: $fecha, displayedComponents: .date)
                }
            }
            .navigationTitle(gastoExistente == nil ? "Nueva Suscripción" : "Editar Suscripción")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Guardar") {
                        guard let montoDouble = Double(monto) else { return }

                        let nuevoGasto = Gasto(
                            id: gastoExistente?.id ?? UUID(),
                            nombre: nombre,
                            monto: montoDouble,
                            fecha: fecha
                        )

                        onGuardar(nuevoGasto)
                        dismiss()
                    }
                }

                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancelar") { dismiss() }
                }
            }
            .onAppear {
                if let gasto = gastoExistente {
                    nombre = gasto.nombre
                    monto = String(format: "%.2f", gasto.monto)
                    fecha = gasto.fecha
                }
            }
        }
    }
}
