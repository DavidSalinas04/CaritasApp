//
//  EventosView.swift
//  caritas
//
//  Created by Angela Pesina on 27/08/24.
//

import SwiftUI

struct EventosView: View {
    // Lista de eventos que quieres mostrar
    let eventos = [
            Card(
                title: "Revisión de Signos Vitales",
                description: "Este es un evento importante para la salud de toda la familia. Los especialistas estarán tomando los signos vitales y brindando consejos sobre cómo mantener un estilo de vida saludable. No te lo pierdas.",
                time: Date(),
                limit: 50,
                imageName: "signos"
            ),
            Card(
                title: "Consulta Médica General",
                description: "Consulta médica general para todas las edades. Los médicos estarán disponibles para consultas y revisiones.",
                time: Date().addingTimeInterval(86400), // Un día después
                limit: 30,
                imageName: "consulta_medica"
            ),
            Card(
                title: "Taller de Nutrición",
                description: "Aprende cómo mejorar tu dieta y llevar un estilo de vida saludable en este taller.",
                time: Date().addingTimeInterval(172800), // Dos días después
                limit: 20,
                imageName: "taller_nutricion"
            ),
            Card(
                title: "Campaña de Vacunación",
                description: "No pierdas la oportunidad de vacunar a tu familia. Se ofrecerán diversas vacunas de manera gratuita.",
                time: Date().addingTimeInterval(259200), // Tres días después
                limit: 100,
                imageName: "vacunacion"
            ),
            Card(
                title: "Clínica Dental Gratuita",
                description: "Consulta dental gratuita para toda la familia. Los odontólogos estarán revisando y dando recomendaciones.",
                time: Date().addingTimeInterval(345600),
                limit: 25,
                imageName: "clinica_dental"
            )
        ]
    
    var body: some View {
        NavigationView { //solo se usa en el contentView
            VStack(spacing: 10) {
                HStack {
                    Spacer()
                }
                
                logoView()
                
                ScrollView {
                    VStack(spacing: 10) {
                        ForEach(eventos) { evento in
                            CardView(card: evento)
                                .padding(.horizontal)
                        }
                    }
                }
                .padding(.top, 0.01)
            }
            .background(Color(red: 228/255, green: 235/255, blue: 230/255))
        }
    }
}

struct EventosView_Previews: PreviewProvider {
    static var previews: some View {
        EventosView()
    }
}
