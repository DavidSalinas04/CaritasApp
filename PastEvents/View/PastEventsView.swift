import SwiftUI

//HU002.2 Como usuario quiero poder visualizar mis eventos para poder ver los eventos pasados y próximos.

//muestra la lista de eventos basados en los indicadores
struct PastEventsView: View {
    @State private var selectedTab = 0
    @State private var upcomingEvents: [Card] = []
    @State private var pastEvents: [Card] = []
    @State private var loading = true
    @State private var errorMessage: String?
    @Namespace private var animation
    
    var body: some View {
        NavigationView {
            ZStack {
                Color(red: 240/255, green: 244/255, blue: 247/255)
                    .edgesIgnoringSafeArea(.all)
                
                VStack(spacing: 0) {
                    headerView
                    tabButtons
                    Spacer().frame(height: 40)  // Ajuste de espaciado entre pestañas y contenido (ajustado a 40)

                    if loading {
                        ProgressView("Cargando eventos...")
                            .padding()
                    } else if let errorMessage = errorMessage {
                        Text("Error: \(errorMessage)")
                            .foregroundColor(.red)
                            .padding()
                    } else {
                        scrollableContent
                    }
                }
            }
            .navigationBarHidden(true)
            .onAppear {
                fetchEvents()
            }
        }
    }

    private var headerView: some View {
        ZStack(alignment: .bottomLeading) {
            Image("consulta_medica")
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(height: 220)
                .clipped()
                .overlay(Color.black.opacity(0.3))
            
            VStack(alignment: .leading, spacing: 5) {
                Text("Mis Eventos")
                    .font(.system(size: 36, weight: .bold, design: .rounded))
                    .foregroundColor(.white)
                Text("Conoce tus eventos")
                    .font(.subheadline)
                    .foregroundColor(.white.opacity(0.8))
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 20)
        }
    }

    private var tabButtons: some View {
        HStack {
            // Botón "Próximos"
            TabButton(title: "Próximos", isSelected: selectedTab == 0, namespace: animation) {
                withAnimation(.spring()) {
                    selectedTab = 0
                }
            }
            .foregroundColor(selectedTab == 0 ? Color.purple : Color.gray)  // Color del texto
            .overlay(
                Rectangle()
                    .frame(height: 2)
                    .foregroundColor(selectedTab == 0 ? Color.purple : Color.clear), // Línea morada solo en el seleccionado
                alignment: .bottom
            )
            .padding(.leading, 70)
            
            Spacer(minLength: -5)
            
            // Botón "Pasados"
            TabButton(title: "Pasados", isSelected: selectedTab == 1, namespace: animation) {
                withAnimation(.spring()) {
                    selectedTab = 1
                }
            }
            .foregroundColor(selectedTab == 1 ? Color.purple : Color.gray)  // Color del texto
            .overlay(
                Rectangle()
                    .frame(height: 2)
                    .foregroundColor(selectedTab == 1 ? Color.purple : Color.clear), // Línea morada solo en el seleccionado
                alignment: .bottom
            )
            .padding(.trailing, 70)
        }
        .padding(.top, 20)
        .padding(.bottom, 10)
        .background(Color.white)
    }

    private var scrollableContent: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                if selectedTab == 0 {
                    if upcomingEvents.isEmpty {
                        Text("No hay eventos próximos.")
                            .foregroundColor(.gray)
                            .padding()
                    } else {
                        ForEach(upcomingEvents) { event in
                            EventCardView(event: event)
                                .frame(height: 150)  // Todas las tarjetas con la misma altura
                                .background(Color.white)
                                .cornerRadius(15)
                                .shadow(radius: 5)
                                .padding(.horizontal, 16)  // Márgenes laterales
                        }
                    }
                } else {
                    if pastEvents.isEmpty {
                        Text("No hay eventos pasados.")
                            .foregroundColor(.gray)
                            .padding()
                    } else {
                        ForEach(pastEvents) { event in
                            EventCardView(event: event)
                                .frame(height: 150)  // Todas las tarjetas con la misma altura
                                .background(Color.white)
                                .cornerRadius(15)
                                .shadow(radius: 5)
                                .padding(.horizontal, 16)  // Márgenes laterales
                        }
                    }
                }
            }
            .padding(.bottom, 20)
        }
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 30, style: .continuous))
        .padding(.top, -30)
    }

    private func fetchEvents() {
        guard let url = URL(string: "http://10.14.255.63:10206/eventos") else { return }
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            guard let data = data, error == nil else {
                DispatchQueue.main.async {
                    self.loading = false
                    self.errorMessage = error?.localizedDescription ?? "Unknown error"
                }
                return
            }
            let jsonDecoder = JSONDecoder()
            do {
                let cards = try jsonDecoder.decode([Card].self, from: data)
                let currentDate = Date()
                let dateFormatter = DateFormatter()
                dateFormatter.dateFormat = "E, dd MMM yyyy HH:mm:ss z"
                dateFormatter.locale = Locale(identifier: "en_US_POSIX")
                dateFormatter.timeZone = TimeZone(secondsFromGMT: 0)

                let upcoming = cards.filter { card in
                    if let eventDate = dateFormatter.date(from: card.FECHA) {
                        return eventDate > currentDate
                    }
                    return false
                }
                
                let past = cards.filter { card in
                    if let eventDate = dateFormatter.date(from: card.FECHA) {
                        return eventDate <= currentDate
                    }
                    return false
                }

                DispatchQueue.main.async {
                    self.upcomingEvents = upcoming
                    self.pastEvents = past
                    self.loading = false
                }
            } catch {
                DispatchQueue.main.async {
                    self.loading = false
                    self.errorMessage = "Decoding error: \(error.localizedDescription)"
                }
            }
        }.resume()
    }
}

// preview
struct PastEventsView_Previews: PreviewProvider {
    static var previews: some View {
        PastEventsView()
            .previewDisplayName("Past Events View")
            .onAppear {
                PastEventsView_Previews.setupDummyData()
            }
    }

    static func setupDummyData() {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "E, dd MMM yyyy HH:mm:ss z"
        
        let upcomingEvent1 = Card(
            ID_EVENTO: 1,
            NOMBRE: "Conferencia de Tecnología",
            DESCRIPCION: "Un evento para explorar nuevas tecnologías.",
            FECHA: dateFormatter.string(from: Date().addingTimeInterval(86400)),
            IMAGEN: "imagen_placeholder",
            NUM_MAX_ASISTENTES: 100,
            PUNTAJE: 85
        )

        let pastEvent1 = Card(
            ID_EVENTO: 2,
            NOMBRE: "Hackathon 2024",
            DESCRIPCION: "Hackathon anual para desarrollar nuevas ideas.",
            FECHA: dateFormatter.string(from: Date().addingTimeInterval(-86400 * 2)),
            IMAGEN: "imagen_placeholder",
            NUM_MAX_ASISTENTES: 150,
            PUNTAJE: 92
        )
    }
}
