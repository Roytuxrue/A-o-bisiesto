//
//  ContentView.swift
//  AnioBisiesto
//
//  Created by Roytuxrue on 02/09/25.
//

import SwiftUI

struct ContentView: View {
    // Año que el usuario escribe
    @State private var userYear: String = ""
    // Resultado del chequeo
    @State private var userResult: String = ""
    
    // Años de ejemplo
    let testYears = [2024, 2023, 2000, 1900]

    var body: some View {
        VStack(spacing: 20) {
            Text("Verificación de Años Bisiestos")
                .font(.title2)
                .bold()

            // Mostrar años de ejemplo
            VStack(alignment: .leading, spacing: 8) {
                Text("Años de ejemplo:")
                    .font(.headline)
                ForEach(testYears, id: \.self) { year in
                    Text("• \(year): \(isLeap(year: year) ? "Bisiesto " : "No bisiesto")")
                }
            }

            Divider()
                .padding(.vertical, 10)

            // Entrada del usuario
            VStack(spacing: 10) {
                Text("Ingresa un año:")
                    .font(.headline)

                TextField("Ejemplo: 2025", text: $userYear)
                    .keyboardType(.numberPad)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding(.horizontal)

                Button("Verificar") {
                    if let year = Int(userYear) {
                        let result = isLeap(year: year)
                        userResult = "\(year) \(result ? "es un año bisiesto" : "no es un año bisiesto")"
                    } else {
                        userResult = "Por favor ingresa un número válido."
                    }
                }
                .buttonStyle(.borderedProminent)

                // Mostrar resultado
                if !userResult.isEmpty {
                    Text(userResult)
                        .padding()
                        .multilineTextAlignment(.center)
                        .foregroundColor(.blue)
                }
            }

            Spacer()
        }
        .padding()
    }

    /// Función para verificar si un año es bisiesto
    func isLeap(year: Int) -> Bool {
        let isDivisibleBy4 = year % 4 == 0
        let isDivisibleBy100 = year % 100 == 0
        let isDivisibleBy400 = year % 400 == 0

        return (isDivisibleBy4 && !isDivisibleBy100) || isDivisibleBy400
    }
}

#Preview {
    ContentView()
}
