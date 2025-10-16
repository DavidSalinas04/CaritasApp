//
//  CardView.swift
//  caritas
//
//  Created by Angela Pesina on 26/08/24.
import SwiftUI

struct CardView: View {
    var card: Card
    let dateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateStyle = .short
        formatter.timeStyle = .short
        return formatter
    }()
    
    var body: some View {
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    VStack(alignment: .leading, spacing: 8) {
                        Text(card.title)
                            .font(.headline)
                            .foregroundColor(.black)
                        
                        
                        Text(card.description)
                            .foregroundColor(.black)
                            .lineLimit(2)
                            .truncationMode(.tail)
                        
                        HStack {
                            Image(systemName: "clock.fill")
                                .foregroundColor(.black)
                            Text("\(dateFormatter.string(from: card.time))")
                                .font(.footnote)
                                .foregroundColor(.black)
                        }//
                        
                        HStack {
                            Image(systemName: "person.2.fill")
                                .foregroundColor(.black)
                            Text("\(card.limit) personas")
                                .font(.footnote)
                                .foregroundColor(.black)
                        }
                    }
                    .layoutPriority(1)
                    
                    Spacer()
                    
                    Image(card.imageName)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 100, height: 100)
                        .clipped()
                        .cornerRadius(10)
                }
                
                
                NavigationLink(destination: PantallaAnteriorView(
                    title: card.title,
                    description: card.description,
                    imageName: card.imageName,
                    time: card.time,
                    limit: card.limit
                )) {
                    Text("Detalles")
                        .padding(.vertical, 8)
                        .frame(maxWidth: .infinity)
                        .background(Color(red: 0.0/255, green: 59.0/255, blue: 92.0/255))
                        .cornerRadius(8)
                        .padding(.top, 8)
                        .foregroundColor(Color(.white))
                } .navigationTitle("Volver")
                    .toolbar(.hidden)
                    .padding()
            }
            .padding(12)
            .background(Color(red: 209.0/255, green: 224.0/255, blue: 215.0/255))
            .cornerRadius(15)
            .shadow(radius: 5)
        }
}


struct CardView_Previews: PreviewProvider {
    static var previews: some View {
        CardView(card: Card(
            title: "Revisión de Signos Vitales",
            description: "Este es un evento importante para la salud de toda la familia. Los especialistas estarán tomando los signos vitales y brindando consejos sobre cómo mantener un estilo de vida saludable. No te lo pierdas. Este es un evento clave para asegurar que todos estén en buena condición.",
            time: Date(),
            limit: 50,
            imageName: "signos.jpeg"
        ))
        .previewLayout(.sizeThatFits)
        .padding()
    }
}
