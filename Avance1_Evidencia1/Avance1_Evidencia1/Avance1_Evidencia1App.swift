//
//  Avance1_Evidencia1App.swift
//  Avance1_Evidencia1
//


import SwiftUI
import SwiftData

@main
struct Avance1_Evidencia1App: App {
    var body: some Scene {
        WindowGroup {
            LoginView()
                .modelContainer(for: [Gasto.self, GastoHogar.self, MetodoPago.self])
        }
    }
}


