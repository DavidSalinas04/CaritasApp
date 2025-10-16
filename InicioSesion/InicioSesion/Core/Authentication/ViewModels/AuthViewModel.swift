//
//  AuthViewModel.swift
//  InicioSesion
//
//  Created by Victoria Marin on 26/08/24.
//

import Foundation

class AuthViewModel: ObservableObject {
    
    @Published var currentUser: User?
    @Published var errorMessage: String?
    
    // Simulamos un usuario fijo para la autenticación

    
    init() {}
    
    func signIn(withEmail email: String, password: String) async throws {
        print("Sign in...")
        // Simula un retraso o tarea en segundo plano
        await Task.sleep(1_000_000_000) // 1 segundo de retraso simulado
        
        if email != "Victoria@gmail.com" {
                   DispatchQueue.main.async {
                       self.errorMessage = "Usuario incorrecto."
                       self.currentUser = nil
                   }
               } else if password != "123secreto" {
                   DispatchQueue.main.async {
                       self.errorMessage = "Contraseña incorrecta."
                       self.currentUser = nil
                   }
               } else {
                   DispatchQueue.main.async {
                       self.errorMessage = nil
                       self.currentUser = User(id: "3", nombre: "Victoria", email: email, password: password)
                   }
               }
           }
    
    func fetchUser() async {
        // Simula una operación en segundo plano para obtener el usuario
        await Task.sleep(1_000_000_000) // 1 segundo de retraso simulado
        
        DispatchQueue.main.async {
            // Asigna el usuario en el hilo principal
            self.currentUser = nil  // Cambia esto para simular un usuario activo o no
        }
    }
}
