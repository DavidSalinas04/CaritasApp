import SwiftUI
import Charts

struct MonthlyEventsChartView: View {
    @State private var eventsData: [String: Int] = [:]
    @ObservedObject var viewModel: AuthViewModel

    let months: [String] = [
        "Enero", "Febrero", "Marzo", "Abril", "Mayo",
        "Junio", "Julio", "Agosto", "Septiembre",
        "Octubre", "Noviembre", "Diciembre"
    ]

    var body: some View {
        VStack {
            Text("Eventos Asistidos por Mes")
                .font(.headline)
                .padding(.top)
            if eventsData.isEmpty {
                Text("Cargando...")
                    .padding()
            } else {
                GeometryReader { geometry in
                    Chart {
                        ForEach(months, id: \.self) { month in
                            LineMark(
                                x: .value("Mes", month),
                                y: .value("Eventos", eventsData[month] ?? 0)
                            )
                            .foregroundStyle(Color(red: 0/255, green: 59/255, blue: 92/255))
                        }
                    }
                    .frame(height: geometry.size.height * 0.7) // Ajustar la altura
                    .padding() // Añadir padding
                }
                .frame(height: 250) // Altura fija para asegurar visibilidad
            }
        }
        .padding()
        .onAppear {
            if let userId = viewModel.currentUser?.id {
                fetchEventsData(for: userId)
            } else {
                print("Usuario no autenticado o no cargado correctamente.")
            }
        }
    }

    func fetchEventsData(for userId: Int) {
        guard let url = URL(string: "http://10.14.255.63:10206/eventos_usuario_por_mes/\(userId)") else {
            print("URL no válida")
            return
        }

        let task = URLSession.shared.dataTask(with: url) { data, response, error in
            guard let data = data, error == nil else {
                print("Error al obtener los datos: \(error?.localizedDescription ?? "Desconocido")")
                return
            }

            // Parsear el JSON
            if let jsonResponse = try? JSONSerialization.jsonObject(with: data, options: []) as? [[String: Any]] {
                DispatchQueue.main.async {
                    var eventsDict: [String: Int] = [:]

                    for event in jsonResponse {
                        if let mes = event["mes"] as? Int, let totalEventos = event["total_eventos"] as? Int {
                            let monthName = months[mes - 1]
                            eventsDict[monthName] = totalEventos
                        }
                    }

                    self.eventsData = eventsDict
                }
            }
        }

        task.resume()
    }
}


struct MonthlyEventsChartView_Previews: PreviewProvider {
    static var previews: some View {
        MonthlyEventsChartView(viewModel: AuthViewModel())
            .previewLayout(.sizeThatFits) // Para ver el diseño en el canvas
    }
}
