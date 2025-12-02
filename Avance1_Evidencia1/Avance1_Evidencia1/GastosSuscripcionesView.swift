//GastosSuscripcionesView.swift

import SwiftUI
import SwiftData

@Model
final class Gasto: Identifiable {
    @Attribute(.unique) var id: UUID
    var nombre: String
    var monto: Double
    var fecha: Date

    init(id: UUID = UUID(), nombre: String, monto: Double, fecha: Date = Date()) {
        self.id = id
        self.nombre = nombre
        self.monto = monto
        self.fecha = fecha
    }
}

struct GastosSuscripcionesView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var gastos: [Gasto]

    @State private var mostrarFormulario = false
    @State private var gastoAEditar: Gasto? = nil

    var total: Double {
        gastos.reduce(0) { $0 + $1.monto }
    }

    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 16) {

                HStack {
                    Text("Mis Suscripciones")
                        .font(.largeTitle)
                        .bold()
                    Spacer()
                    Button(action: { mostrarFormulario = true }) {
                        Image(systemName: "plus.circle.fill")
                            .font(.title)
                            .foregroundColor(.blue)
                    }
                }

                List {
                    ForEach(gastos) { gasto in
                        HStack {
                            VStack(alignment: .leading) {
                                Text(gasto.nombre)
                                    .font(.headline)
                                Text("Fecha: \(gasto.fecha, formatter: dateFormatter)")
                                    .font(.subheadline)
                                    .foregroundColor(.gray)
                            }
                            Spacer()
                            Text(String(format: "$%.2f", gasto.monto))
                                .bold()
                        }
                        .swipeActions(edge: .trailing) {
                            Button(role: .destructive) { eliminarGasto(gasto) } label: {
                                Label("Eliminar", systemImage: "trash")
                            }
                            Button { gastoAEditar = gasto } label: {
                                Label("Editar", systemImage: "pencil")
                            }
                            .tint(.orange)
                        }
                    }
                }
                .listStyle(InsetGroupedListStyle())

                HStack {
                    Spacer()
                    Text("Total: \(String(format: "$%.2f", total))")
                        .font(.title2)
                        .bold()
                    Spacer()
                }

                Spacer()
            }
            .padding()
            .sheet(item: $gastoAEditar) { gasto in
                FormularioGastoView(gastoExistente: gasto) { nuevoGasto in
                    gasto.nombre = nuevoGasto.nombre
                    gasto.monto = nuevoGasto.monto
                    gasto.fecha = nuevoGasto.fecha
                    gastoAEditar = nil
                }
            }
            .sheet(isPresented: $mostrarFormulario) {
                FormularioGastoView { nuevoGasto in
                    modelContext.insert(nuevoGasto)
                }
            }
        }
    }

    // Función para eliminar gasto
    private func eliminarGasto(_ gasto: Gasto) {
        modelContext.delete(gasto)
    }
}

// Formateador de fechas
private let dateFormatter: DateFormatter = {
    let formatter = DateFormatter()
    formatter.dateStyle = .short
    formatter.timeStyle = .none
    return formatter
}()

