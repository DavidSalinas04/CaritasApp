//
//  ContentView.swift
//  logIn
//
//  Created by Victoria Marin on 23/08/24.
//

import SwiftUI
import Foundation

struct ContentView: View {
    @EnvironmentObject var authViewModel: AuthViewModel

    var body: some View {
        Group {
            if authViewModel.currentUser != nil {
                //implementa el tab view
                TabView {
                    EventosView()
                        .tabItem {
                            Label("Eventos", systemImage: "house.fill")
                        }
                    RecompensasView(viewModel: authViewModel)
                        .tabItem {
                            Label("Recompensas", systemImage: "medal.fill")
                        }
                    PastEventsView() //events past view
                        .tabItem {
                            Label("Mis Eventos", systemImage: "calendar")
                        }
                    HomeView() //events past view
                        .tabItem {
                            Label("Retos", systemImage: "trophy.fill")
                        }
                    
                    // pasa perfil view
                    PerfilView(viewModel: authViewModel)
                        .tabItem {
                            Label("Perfil", systemImage: "person.fill")
                        }
                }
            } else {
                LogInView() // muestra el login
            }
        }
        .onAppear {
            Task {
                await authViewModel.fetchUser()
            }
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
            .environmentObject(AuthViewModel()) // Provide an instance for previews
    }
}
