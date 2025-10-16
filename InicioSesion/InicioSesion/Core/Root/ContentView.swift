//
//  ContentView.swift
//  logIn
//
//  Created by Victoria Marin on 23/08/24.
//

import SwiftUI
import Foundation

struct ContentView: View {
    
    @EnvironmentObject var viewModel: AuthViewModel
    
    var body: some View {
        Group {
            if viewModel.currentUser != nil {
                EventosView()
            } else {
                LogInView()
            }
        }
        .onAppear {
            Task {
                await viewModel.fetchUser()  // Simula la obtención del usuario cuando aparece la vista
            }
        }
    }
}
        
struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
            .environmentObject(AuthViewModel())
    }
}
