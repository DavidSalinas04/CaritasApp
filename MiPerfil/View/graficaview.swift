import SwiftUI
import Charts

struct MonthlyEventsChartView: View {
    // Definir los meses en el orden correcto
    let months: [String] = [
        "Enero", "Febrero", "Marzo", "Abril", "Mayo",
        "Junio", "Julio", "Agosto", "Septiembre",
        "Octubre", "Noviembre", "Diciembre"
    ]
    
    // Datos de eventos para cada mes
    let eventsData: [String: Int] = [
        "Enero": 2,
        "Febrero": 4,
        "Marzo": 2,
        "Abril": 4,
        "Mayo": 1,
        "Junio": 9,
        "Julio": 4,
        "Agosto": 6,
        "Septiembre": 2,
        "Octubre": 4,
        "Noviembre": 8,
        "Diciembre": 2
    ]

    var body: some View {
        VStack {
            Text("Eventos Asistidos por Mes")
                .font(.headline)

            Chart {
                ForEach(months, id: \.self) { month in
                    BarMark(
                        x: .value("Mes", month),
                        y: .value("Eventos", eventsData[month] ?? 0)
                    )
                    .foregroundStyle(Color(red: 0/255, green: 59/255, blue: 92/255))
                }
            }
            .padding()
            .frame(height: 200)
        }
    }
}

struct MonthlyEventsChartView_Previews: PreviewProvider {
    static var previews: some View {
        MonthlyEventsChartView()
    }
}

