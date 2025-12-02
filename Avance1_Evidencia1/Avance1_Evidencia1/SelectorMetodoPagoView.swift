//SelectorMetodoPagoView.swift

import SwiftUI
import SwiftData

struct SelectorMetodoPagoView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) var dismiss

    @Query private var metodos: [MetodoPago]
    @Binding var seleccion: MetodoPago?

    @State private var mostrarFormularioNuevo = false
    @State private var metodoAEditar: MetodoPago?

    var body: some View {
        NavigationStack {
            List {
                ForEach(metodos) { metodo in
                    HStack {
                        Text(metodo.nombre)
                        Spacer()
                        if metodo.id == seleccion?.id {
                            Image(systemName: "checkmark")
                                .foregroundColor(.blue)
                        }
                    }
                    .contentShape(Rectangle())
                    .onTapGesture {
                        seleccion = metodo
                        dismiss()
                    }
                    .swipeActions(edge: .trailing) {
                        Button(role: .destructive) { eliminarMetodo(metodo) } label: {
                            Label("Eliminar", systemImage: "trash")
                        }
                        Button { metodoAEditar = metodo } label: {
                            Label("Editar", systemImage: "pencil")
                        }
                        .tint(.orange)
                    }
                }
            }
            .navigationTitle("Métodos de Pago")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { mostrarFormularioNuevo = true }) {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(item: $metodoAEditar) { metodo in
                EditarMetodoPagoView(metodo: metodo) { nuevoNombre in
                    metodo.nombre = nuevoNombre
                    metodoAEditar = nil
                }
            }
            .sheet(isPresented: $mostrarFormularioNuevo) {
                CrearMetodoPagoView {
                    mostrarFormularioNuevo = false
                }
            }
        }
    }

    private func eliminarMetodo(_ metodo: MetodoPago) {
        modelContext.delete(metodo)
        if seleccion?.id == metodo.id { seleccion = nil }
    }
}
