//
//  SmallCardView.swift
//  caritas
//
//  Created by Danaé Sánchez on 13/09/24.
//

import SwiftUI

enum AlertType: Identifiable {
    case confirm, insufficientPoints

    var id: Int {
        hashValue
    }
}

struct SmallCardView: View {
    @ObservedObject var viewModel: AuthViewModel
    @State private var alertType: AlertType?
    @State private var errorMessage: String?
    @State private var showQRCodeView = false  // Estado para mostrar la vista del QR
    
    var recompensa: Recompensa
    
    let dateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateStyle = .short
        formatter.timeStyle = .short
        return formatter
    }()
    
    private func restarPuntos() {
        guard let userId = viewModel.currentUser?.id else {
            self.errorMessage = "Usuario no encontrado."
            return
        }
        
        let idRecompensa: Int = recompensa.ID_BENEFICIO
        
        // Crear la URL con los parámetros en la ruta
        let urlString = "http://10.14.255.63:10206/canjear/\(userId)/\(idRecompensa)"
        
        guard let url = URL(string: urlString) else {
            DispatchQueue.main.async {
                self.errorMessage = "URL inválida."
            }
            return
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = nil
        
        let task = URLSession.shared.dataTask(with: request) { data, response, error in
            if let error = error {
                DispatchQueue.main.async {
                    self.errorMessage = "Error: \(error.localizedDescription)"
                }
                return
            }
            
            if let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 {
                DispatchQueue.main.async {
                    // Actualizar puntos del usuario
                    viewModel.currentUser?.puntos -= recompensa.COSTO
                    self.errorMessage = "Canje realizado con éxito. Se restaron \(recompensa.COSTO) puntos."
                    viewModel.recompensasCanjeadas.append(recompensa.ID_BENEFICIO) // Añadir el canje a la lista
                    self.ajustarCupos()
                }
            } else {
                DispatchQueue.main.async {
                    self.errorMessage = "Error al realizar el canje."
                }
            }
        }
        
        task.resume()
    }
    
    private func ajustarCupos() {
        // Crear URL
        guard let url = URL(string: "http://10.14.255.63:10206/beneficios/update_cupos/\(recompensa.ID_BENEFICIO)") else {
            print("URL inválida.")
            return
        }
        
        // Configurar la solicitud
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        // Realizar la solicitud
        let task = URLSession.shared.dataTask(with: request) { data, response, error in
            if let error = error {
                print("Error: \(error.localizedDescription)")
                return
            }
            
            // Manejar la respuesta
            if let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 {
                print("Cupos actualizados con éxito.")
            } else {
                print("Error en la solicitud o cupos no actualizados.")
            }
        }
        
        task.resume()
    }

    var body: some View {
        var isRecompensaCanjeada: Bool {
            return viewModel.recompensasCanjeadas.contains(recompensa.ID_BENEFICIO)
        }
        let buttonColor = isRecompensaCanjeada ? Color.gray : Color(red: 0.0/255, green: 59.0/255, blue: 92.0/255)
        let buttonDisabled = isRecompensaCanjeada
        let backgroundColor = isRecompensaCanjeada ? Color.gray.opacity(0.15) : Color(red: 209.0/255, green: 224.0/255, blue: 215.0/255)
        
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Spacer()
                        Text(recompensa.NOMBRE)
                            .font(.headline)
                            .foregroundColor(.black)
                        Spacer()
                    }
                    
                    HStack {
                        Image(systemName: "exclamationmark.warninglight.fill")
                            .foregroundColor(.black)
                        Text("\(recompensa.NUM_MAX_DISPONIBLES) disponibles")
                            .font(.footnote)
                            .foregroundColor(.black)
                    }
                }
                .layoutPriority(1)
                
                Spacer()
            }
            
            Button("\(recompensa.COSTO) puntos") {
                guard !buttonDisabled else { return }
                
                let puntosUsuario = viewModel.currentUser?.puntos ?? 0
                
                if puntosUsuario < recompensa.COSTO {
                    alertType = .insufficientPoints
                } else {
                    alertType = .confirm
                }
            }
            .alert(item: $alertType) { alertType in
                switch alertType {
                case .confirm:
                    return Alert(title: Text("\(recompensa.NOMBRE)"),
                         message: Text("\(recompensa.DESCRIPCION)"),
                         primaryButton: .default(Text("Canjear \(recompensa.COSTO) puntos")) {
                             restarPuntos()
                             },
                            secondaryButton: .cancel())
                case .insufficientPoints:
                    return Alert(title: Text("Puntos Insuficientes"),
                         message: Text("No tienes suficientes puntos para canjear \(recompensa.NOMBRE)."),
                         dismissButton: .default(Text("Aceptar")))
                }
            }
            .bold()
            .padding(.vertical, 8)
            .frame(maxWidth: .infinity)
            .background(buttonColor)
            .cornerRadius(8)
            .foregroundColor(Color(.white))
            .disabled(buttonDisabled)

            // Mostrar NavigationLink solo si la recompensa fue canjeada
            if isRecompensaCanjeada {
                NavigationLink(destination: QRCodeView(beneficioNombre: recompensa.NOMBRE)) {
                    Text("Ver QR")
                        .bold()
                        .padding(.vertical, 8)
                        .frame(maxWidth: .infinity)
                        .background(Color(red: 0.0/255, green: 59.0/255, blue: 92.0/255))
                        .cornerRadius(8)
                        .foregroundColor(Color(.white))
                }
            } else {
                Button("Ver QR") {
                    // No hace nada porque no ha sido canjeada
                }
                .bold()
                .padding(.vertical, 8)
                .frame(maxWidth: .infinity)
                .background(Color.gray)
                .cornerRadius(8)
                .foregroundColor(Color(.white))
                .disabled(true) // Deshabilitar el botón si la recompensa no ha sido canjeada
            }
        }
        .padding(12)
        .background(backgroundColor)
        .cornerRadius(15)
        .shadow(radius: 5)
    }
}

struct SmallCardView_Previews: PreviewProvider {
    static var previews: some View {
        SmallCardView(viewModel: AuthViewModel(), recompensa: Recompensa(
            ID_BENEFICIO: 1,
            NOMBRE: "Vacaciones",
            DESCRIPCION: "Dos días de vacaciones pagadas.",
            COSTO: 150,
            NUM_MAX_DISPONIBLES: 5
        ))
        .previewLayout(.sizeThatFits)
        .padding()
    }
}
