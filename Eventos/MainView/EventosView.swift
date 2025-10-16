import SwiftUI

struct EventosView: View {
    @State private var cards: [Card] = []
    @State private var loading = true
    @State private var errorMessage: String?
    
    init() {
        // Modificar el color de fondo de la tab bar solo en esta vista
        let appearance = UITabBarAppearance()
        appearance.backgroundColor = UIColor(red: 228/255, green: 235/255, blue: 230/255, alpha: 1.0)
        UITabBar.appearance().scrollEdgeAppearance = appearance
        UITabBar.appearance().standardAppearance = appearance
    }

    func callAPIEventos() {
        let url = URL(string: "http://10.14.255.63:10206/eventos")!

        let task = URLSession.shared.dataTask(with: url) { data, response, error in
            guard let data = data, error == nil else {
                DispatchQueue.main.async {
                    self.loading = false
                    self.errorMessage = error?.localizedDescription ?? "Unknown error"
                }
                return
            }

            // Imprimir la respuesta para depuración
            if let jsonString = String(data: data, encoding: .utf8) {
                print("Response JSON: \(jsonString)")
            }

            let jsonDecoder = JSONDecoder()
            do {
                let cards = try jsonDecoder.decode([Card].self, from: data) // Decodificar directamente como array
                DispatchQueue.main.async {
                    self.cards = cards
                    self.loading = false
                }
            } catch {
                DispatchQueue.main.async {
                    self.loading = false
                    self.errorMessage = "Decoding error: \(error.localizedDescription)"
                }
            }
        }
        task.resume()
    }
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 10) {
                HStack {
                    Spacer()
                }
                
                logoView()
                        
                if loading {
                    ProgressView("Cargando eventos...")
                        .padding()
                } else if let errorMessage = errorMessage {
                    Text("Error: \(errorMessage)")
                        .foregroundColor(.red)
                        .padding()
                } else {
                    ScrollView {
                        VStack(spacing: 16) { // Aumentar el espaciado entre las tarjetas
                            ForEach(cards) { card in
                                CardView(card: card)
                                    .padding(.vertical, 8) // Añadir padding adicional a cada tarjeta
                            }
                        }
                        .padding(.horizontal, 24.0)
                        .padding(.top, 24.0)
                    }
                }
            }
            .navigationBarHidden(true)
            .padding(.top, 0.01)
            .background(Color(red: 228/255, green: 235/255, blue: 230/255)) // Color de fondo para la pestaña de eventos
            .onAppear {
                callAPIEventos()
            }
        }
    }
}

struct EventosView_Previews: PreviewProvider {
    static var previews: some View {
        EventosView()
    }
}
