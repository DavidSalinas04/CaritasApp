//
//  Structures.swift
//  InicioSesion
//
//  Created by Victoria Marin on 25/09/24.
//

import SwiftUI

//define el boton de tab,
struct TabButton: View {
    let title: String
    let isSelected: Bool
    let namespace: Namespace.ID
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack {
                Text(title)
                    .font(.system(size: 16, weight: .semibold, design: .rounded))
                    .foregroundColor(isSelected ? .black : .gray)
                
                if isSelected {
                    Capsule()
                        .fill(Color(red: 161/255, green: 90/255, blue: 149/255))
                        .frame(height: 3)
                        .matchedGeometryEffect(id: "Tab", in: namespace)
                }
            }
        }
    }
}

//muestra la vista de las cards
struct EventCardView: View {
    var event: Card
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(event.NOMBRE)
                .font(.headline)
                .foregroundColor(.black)
            
            Text(event.DESCRIPCION)
                .foregroundColor(.black)
                .lineLimit(2)
                .truncationMode(.tail)
            
            HStack {
                Image(systemName: "clock.fill")
                    .foregroundColor(.black)
                Text(event.FECHA)
                    .font(.footnote)
                    .foregroundColor(.black)
            }
            
            HStack {
                Image(systemName: "person.2.fill")
                    .foregroundColor(.black)
                Text("\(event.NUM_MAX_ASISTENTES) personas")
                    .font(.footnote)
                    .foregroundColor(.black)
            }
            
            HStack {
                Image(systemName: "arrowtriangle.up.circle.fill")
                    .foregroundColor(.black)
                Text("\(event.PUNTAJE) Puntaje")
                    .font(.footnote)
                    .foregroundColor(.black)
            }
        }
        .padding()
        .background(Color.white)
        .cornerRadius(15)
        .shadow(radius: 5)
    }
}


