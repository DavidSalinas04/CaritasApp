//
//  LogInView.swift
//  logIn
//
//  Created by Victoria Marin on 23/08/24.
//

import SwiftUI
import Foundation

struct LogInView: View {
    @State private var usuario : String = ""
    @State private var password : String = ""
    @EnvironmentObject var viewModel: AuthViewModel
    
    var body: some View {
        VStack {
            Image("logo")
                .resizable(resizingMode: .stretch)
                .aspectRatio(contentMode: .fit)
                .padding(.horizontal)
                .frame(width: 330)
            Image("logo2")
                .resizable(resizingMode: .stretch)
                .aspectRatio(contentMode: .fit)
                .padding([.leading, .bottom, .trailing])
                .frame(width: 130)
            
            HStack{Spacer()}
            Text("Usuario")
                .multilineTextAlignment(.leading)
                .bold()
                .padding(.leading, -177.0)
            
            TextField("Usuario", text: $usuario)
                .padding(.bottom)
                .keyboardType(.emailAddress)
                .autocorrectionDisabled()
                .textFieldStyle(.roundedBorder)
                .foregroundColor(.black)
            
            Text("Contraseña")
                .multilineTextAlignment(.leading)
                .bold()
                .padding(.leading, -177.0)
            
            SecureField("Contraseña", text: $password)
                .padding(.bottom)
                .textFieldStyle(.roundedBorder)
                .foregroundColor(.black)
            
            if let errorMessage = viewModel.errorMessage {
                Text(errorMessage)
                .foregroundColor(.red)
                .bold()
                .padding(.top, 10)
            }
            
            HStack {
                Button(action: {
                    Task {
                        try await viewModel.signIn(withEmail: usuario, password: password)
                    }
                }) {
                    Text("Iniciar sesión")
                        .font(.headline)
                        .fontWeight(.bold)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color(red: 0/255, green: 59/255, blue: 92/255))
                        .foregroundColor(.white)
                        .cornerRadius(8)
                }
            }
            .padding(.top, 1.0)
            Spacer()
        }.padding()
            .background(Color(red: 228/255, green: 235/255, blue: 230/255))
    }
    
}
    
    struct inicioSesion: Codable {
        let usuario: String
        let password: String
    }
    
    
    #Preview {
        LogInView()
            .environmentObject(AuthViewModel())
    }
    
    

