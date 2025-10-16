import Foundation

class AuthViewModel: ObservableObject {
    
    @Published var currentUser: User?
    @Published var errorMessage: String?
    @Published var recompensasCanjeadas: [Int] = [] // IDs de las recompensas canjeadas
    @Published var attendanceConfirmed: [Int: Bool] = [:] // Diccionario para el estado de asistencia por ID de evento

    // Inicializa
    init() {}

    // Función para sign in
    func signIn(withEmail email: String, password: String) async throws {
        guard let url = URL(string: "http://10.14.255.63:10206/login") else {
            DispatchQueue.main.async {
                self.errorMessage = "Invalid URL"
            }
            return
        }
        // Construye estructura para enviar
        let body: [String: String] = [
            "email": email,
            "contrasena": password
        ]
        // Envía el JSON
        guard let jsonData = try? JSONSerialization.data(withJSONObject: body) else {
            DispatchQueue.main.async {
                self.errorMessage = "Failed to encode JSON"
            }
            return
        }
        // Usa el método POST
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = jsonData
        
        do {
            let (data, response) = try await URLSession.shared.data(for: request)

            // Revisa el código de estado
            if let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 {
                // Decodifica lo que trae el API
                let decodedResponse = try JSONDecoder().decode(UserResponse.self, from: data)

                DispatchQueue.main.async {
                    // Crea al usuario con las características del API
                    self.currentUser = User(id: decodedResponse.user.id,
                                            nombre: decodedResponse.user.nombre,
                                            aPaterno: decodedResponse.user.aPaterno,
                                            email: decodedResponse.user.email,
                                            puntos: decodedResponse.user.puntos,
                                            ocupacion: decodedResponse.user.ocupacion,
                                            eventosAsistidos: decodedResponse.user.eventosAsistidos,
                                            genero: decodedResponse.user.genero)
                    self.errorMessage = nil
                }
            } else {
                DispatchQueue.main.async {
                    self.errorMessage = "Usuario o Contraseña Incorrecta"
                    self.currentUser = nil
                }
            }
        } catch {
            DispatchQueue.main.async {
                self.errorMessage = "Ocurrió un error: \(error.localizedDescription)"
            }
        }
    }
    
    func logout() {
        DispatchQueue.main.async {
            self.currentUser = nil // Limpia el usuario actual
            self.attendanceConfirmed.removeAll() // Reinicia el estado de confirmación para todos los eventos
        }
    }

    func fetchUser() async {
        await Task.sleep(1_000_000_000)

        DispatchQueue.main.async {
            self.currentUser = nil
        }
    }
}
