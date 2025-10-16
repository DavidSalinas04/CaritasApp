//
//  PantallaAnteriorRecompensas.swift
//  InicioSesion
//
//  Created by Alumno on 13/09/24.
//

import SwiftUI

struct PantallaAnteriorRecompensasView: View {
    var title: String
    var description: String
    var cost: Int
    var limit: Int
    
    var body: some View {
        VStack {
            logoView()
            VStack(alignment: .leading, spacing: 0) {
                
                Text(title)
                    .font(.headline)
                    .padding(.bottom, 4)
                
                Text(description)
                    .foregroundStyle(.black)

                    .padding(.bottom, 4)
                
                HStack {
                    Image(systemName: "clock.fill")
                        .foregroundColor(.black)
                }
                
                HStack {
                    Image(systemName: "person.2.fill")
                        .foregroundColor(.black)
                    Text("\(limit) personas")
                        .font(.footnote)
                        .foregroundColor(.black)
                }
            }
            .padding()

            HStack {
                Spacer()
                Button("Asistir") {
                    // Acción del botón
                }
                .padding()
                .font(.title2)
                .frame(maxWidth: .infinity)
                .foregroundColor(.white)
                .background(Color(red: 14/255, green: 145/255, blue: 159/255))
                .cornerRadius(8)
                Spacer()
            }
            Spacer()
        } .offset(y:-80)
        .background(Color(red: 228/255, green: 235/255, blue: 230/255))
    }
}

#Preview {
    PantallaAnteriorRecompensasView(
        title: "Título del Evento",
        description: "Descripción del evento.",
        cost: 150,
        limit: 50
    )
}
