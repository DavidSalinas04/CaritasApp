import SwiftUI

// ViewModel para gestionar la lógica del leaderboard
class LeaderboardViewModel: ObservableObject {
    @Published var usuarios: [Usuario] = []

    func fetchUsuarios() {
        guard let url = URL(string: "http://10.14.255.63:10206/usuarios_puntos") else {
            print("URL no válida")
            return
        }

        let task = URLSession.shared.dataTask(with: url) { data, response, error in
            guard let data = data, error == nil else {
                print("Error al obtener los datos: \(error?.localizedDescription ?? "Desconocido")")
                return
            }

            if let jsonResponse = try? JSONSerialization.jsonObject(with: data, options: []) as? [[String: Any]] {
                DispatchQueue.main.async {
                    self.usuarios = jsonResponse.compactMap { dict in
                        guard let nombre = dict["NOMBRE"] as? String,
                              let aPaterno = dict["A_PATERNO"] as? String,
                              let puntos = dict["PUNTOS"] as? Int else {
                            return nil
                        }
                        return Usuario(nombre: nombre, aPaterno: aPaterno, puntos: puntos)
                    }.sorted { $0.puntos > $1.puntos } // Ordenar por puntos de mayor a menor
                }
            }
        }

        task.resume()
    }
}

struct LeaderboardView: View {
    @ObservedObject var leaderboardViewModel = LeaderboardViewModel()
    @Environment(\.presentationMode) var presentationMode // Para controlar la navegación manualmente

    var body: some View {
        VStack {
            HStack {
                Button(action: {
                    presentationMode.wrappedValue.dismiss() // Regresa a la vista anterior
                }) {
                    HStack {
                        Image(systemName: "chevron.backward") // Icono de retroceso
                        Text("Atrás")
                            .font(.title2)
                            .fontWeight(.medium)
                    }
                    .foregroundColor(.blue)
                }
                Spacer()
            }
            .padding()

            Text("Leaderboard")
                .font(.largeTitle)
                .fontWeight(.bold)
                .foregroundColor(Color(red: 0, green: 156/255, blue: 166/255))
                .padding()

            if leaderboardViewModel.usuarios.isEmpty {
                Text("Cargando...")
                    .padding()
            } else {
                List(Array(leaderboardViewModel.usuarios.enumerated()), id: \.element.id) { index, usuario in
                    HStack {
                        Text("#\(index + 1)")
                            .font(.title2)
                            .fontWeight(.heavy)
                            .foregroundColor(getMedalColor(for: index))
                            .frame(width: 40, alignment: .leading)
                        
                        VStack(alignment: .leading) {
                            Text("\(usuario.nombre) \(usuario.aPaterno)")
                                .font(.headline)
                                .foregroundColor(.black)
                            Text("Puntos: \(usuario.puntos)")
                                .font(.subheadline)
                                .foregroundColor(.gray)
                        }
                        Spacer()
                        Text("\(usuario.puntos)")
                            .font(.title3)
                            .fontWeight(.bold)
                            .foregroundColor(Color(red: 0, green: 156/255, blue: 166/255))
                    }
                    .padding()
                    .cornerRadius(10)
                    .shadow(color: .gray.opacity(0.3), radius: 5, x: 0, y: 5)
                    .padding(.vertical, 5)
                }
                .navigationBarHidden(true)
                .scrollContentBackground(.hidden)
                .background(Color(red: 228/255, green: 235/255, blue: 230/255)) // Fondo de la lista
            }
        }
        .padding()
        .background(Color(red: 228/255, green: 235/255, blue: 230/255)) // Fondo general de la vista
        .onAppear {
            leaderboardViewModel.fetchUsuarios()
        }
    }

    // Función para obtener el color según la posición del usuario
    func getMedalColor(for index: Int) -> Color {
        switch index {
        case 0:
            return Color.yellow // Dorado para el primer lugar
        case 1:
            return Color.gray // Plateado para el segundo lugar
        case 2:
            return Color(red: 205/255, green: 127/255, blue: 50/255) // Bronce para el tercer lugar
        default:
            return Color.gray // Gris para las demás posiciones
        }
    }
}







// Vista previa para SwiftUI
struct LeaderboardView_Previews: PreviewProvider {
    static var previews: some View {
        LeaderboardView()
    }
}
