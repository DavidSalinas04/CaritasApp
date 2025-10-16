//
//  QRCodeView.swift
//  InicioSesion
//
//  Created by Angela Pesina on 15/10/24.
//

import SwiftUI
import CoreImage.CIFilterBuiltins

struct QRCodeView: View {
    var beneficioNombre: String
    @State private var randomCode: String = ""
    @Environment(\.presentationMode) var presentationMode  // Para controlar la navegación hacia atrás

    // Genera un código QR a partir de un string
    func generateQRCode(from string: String) -> UIImage {
        let filter = CIFilter.qrCodeGenerator()
        let data = Data(string.utf8)
        filter.setValue(data, forKey: "inputMessage")

        if let outputImage = filter.outputImage {
            let scaleX = 300 / outputImage.extent.size.width
            let scaleY = 300 / outputImage.extent.size.height
            let transformedImage = outputImage.transformed(by: CGAffineTransform(scaleX: scaleX, y: scaleY))

            if let cgImage = CIContext().createCGImage(transformedImage, from: transformedImage.extent) {
                return UIImage(cgImage: cgImage)
            }
        }
        return UIImage(systemName: "xmark.circle") ?? UIImage()
    }

    // Función que genera un código aleatorio de 8 caracteres
    func generateRandomCode() -> String {
        let lettersAndNumbers = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
        return String((0..<8).map { _ in lettersAndNumbers.randomElement()! })
    }

    var body: some View {
        VStack(spacing: 20) {
            Spacer()

            // Nombre del beneficio justo arriba del código QR, con mayor tamaño
            Text(beneficioNombre)
                .font(.system(size: 32, weight: .bold))  // Tamaño de fuente mayor
                .foregroundColor(Color(red: 0.0/255, green: 59.0/255, blue: 92.0/255))

            // Recuadro morado de fondo bajo el código QR
            ZStack {
                // Fondo morado con esquinas redondeadas
                RoundedRectangle(cornerRadius: 15)
                    .fill(Color.purple.opacity(0.15))  // Fondo morado con un poco de transparencia
                    .frame(width: 270, height: 270)  // Tamaño del recuadro de fondo
                
                // Muestra el código QR generado con el código aleatorio
                Image(uiImage: generateQRCode(from: randomCode))
                    .resizable()
                    .frame(width: 250, height: 250)
                    .padding()
            }

            // Mostrar el código aleatorio generado debajo del QR (opcional)
            Text("Código generado: \(randomCode)")
                .font(.subheadline)
                .padding()

            // Botón de "Volver" justo debajo del QR
            Button(action: {
                // Acción para regresar a la vista anterior
                presentationMode.wrappedValue.dismiss()  // Navega hacia atrás
            }) {
                Text("Volver")
                    .bold()
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color(red: 0.0/255, green: 59.0/255, blue: 92.0/255))
                    .foregroundColor(.white)
                    .cornerRadius(10)
                    .padding(.horizontal, 30)
            }

            Spacer()
        }
        .background(Color(red: 228/255, green: 235/255, blue: 230/255).ignoresSafeArea())
        .navigationBarTitle("Código QR", displayMode: .inline)
        .navigationBarBackButtonHidden(true)  // Oculta el botón de retroceso
        .onAppear {
            // Generar el código aleatorio cuando aparece la vista
            randomCode = generateRandomCode()
        }
    }
}

struct QRCodeView_Previews: PreviewProvider {
    static var previews: some View {
        QRCodeView(beneficioNombre: "Acceso VIP")
    }
}
