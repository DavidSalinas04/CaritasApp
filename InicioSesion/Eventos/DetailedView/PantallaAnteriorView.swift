//
//  PantallaAnteriorView.swift
//  caritas
//
//  Created by Angela Pesina on 27/08/24.
//

import SwiftUI

struct PantallaAnteriorView: View {
    var title: String
    var description: String
    var imageName: String
    var time: Date
    var limit: Int

    private var dateFormatter: DateFormatter {
        let formatter = DateFormatter()
        formatter.dateStyle = .full
        formatter.timeStyle = .short
        return formatter
    }

    var body: some View {
        VStack {
            logoView()
            Image(imageName)
                .resizable(resizingMode: .stretch)
                .aspectRatio(contentMode: .fill)
                .padding(.bottom, 1)
                .frame(width: 200)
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
                    Text(dateFormatter.string(from: time))
                        .font(.footnote)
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
        }
        .offset(y:-80)
        .background(Color(red: 228/255, green: 235/255, blue: 230/255))  
    }
}

#Preview {
    PantallaAnteriorView(
        title: "Título del Evento",
        description: "Descripción del evento.",
        imageName: "imagen_de_ejemplo.jpeg",
        time: Date(),
        limit: 50
    )
}
