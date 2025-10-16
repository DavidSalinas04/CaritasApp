//
//  InicioSesionApp.swift
//  InicioSesion
//
//  Created by Victoria Marin on 26/08/24.
//

import SwiftUI

@main

struct InicioSesionApp: App {
    @StateObject var viewModel = AuthViewModel()
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(viewModel)
        }
    }
}
