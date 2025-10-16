//
//  Estructura.swift
//  InicioSesion
//
//  Created by Alumno on 15/10/24.
//

import Foundation

struct Usuario: Identifiable {
    let id = UUID() // Puedes usar un ID único si no tienes un ID desde la API
    let nombre: String
    let aPaterno: String
    let puntos: Int
}
