import SwiftUI

struct CardView: View {
    var card: Card

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                VStack(alignment: .leading, spacing: 8) {
                    Text(card.NOMBRE)
                        .font(.headline)
                        .foregroundColor(.black)

                    Text(card.DESCRIPCION)
                        .foregroundColor(.black)
                        .lineLimit(2)
                        .truncationMode(.tail)

                    HStack {
                        Image(systemName: "clock.fill")
                            .foregroundColor(.black)
                        Text(card.FECHA)
                            .font(.footnote)
                            .foregroundColor(.black)
                    }

                    HStack {
                        Image(systemName: "person.2.fill")
                            .foregroundColor(.black)
                        Text("\(card.NUM_MAX_ASISTENTES) personas")
                            .font(.footnote)
                            .foregroundColor(.black)
                    }

                    HStack {
                        Image(systemName: "arrowtriangle.up.circle.fill")
                            .foregroundColor(.black)
                        Text("\(card.PUNTAJE) Puntaje")
                            .font(.footnote)
                            .foregroundColor(.black)
                    }
                }
                .layoutPriority(1)

                Spacer()

                if let url = URL(string: card.IMAGEN), !card.IMAGEN.isEmpty {
                    AsyncImage(url: url) { phase in
                        switch phase {
                        case .empty:
                            ProgressView() // Indicador de carga mientras se descarga la imagen
                        case .success(let image):
                            image
                                .resizable()
                                .scaledToFill()
                                .frame(width: 100, height: 100)
                                .clipped()
                                .cornerRadius(10)
                        case .failure:
                            Image(systemName: "photo") // Imagen de reserva si falla la carga
                                .resizable()
                                .scaledToFit()
                                .frame(width: 100, height: 100)
                                .foregroundColor(.gray)
                                .cornerRadius(10)
                        @unknown default:
                            EmptyView()
                        }
                    }
                } else {
                    Image(systemName: "photo")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 100, height: 100)
                        .foregroundColor(.gray)
                        .cornerRadius(10)
                }
            }

            NavigationLink(destination: PantallaAnteriorView(
                ID_EVENTO: card.ID_EVENTO,
                NOMBRE: card.NOMBRE,
                DESCRIPCION: card.DESCRIPCION,
                FECHA: card.FECHA,
                IMAGEN: card.IMAGEN,
                NUM_MAX_ASISTENTES: card.NUM_MAX_ASISTENTES,
                PUNTAJE: card.PUNTAJE
            )) {
                Text("Detalles")
                    .padding(.vertical, 8)
                    .frame(maxWidth: .infinity)
                    .background(Color(red: 0.0/255, green: 59.0/255, blue: 92.0/255))
                    .cornerRadius(8)
                    .padding(.top, 8)
                    .foregroundColor(.white)
            }
        }
        .padding(12)
        .background(Color(red: 209.0/255, green: 224.0/255, blue: 215.0/255))
        .cornerRadius(15)
        .shadow(radius: 5)
    }
}
