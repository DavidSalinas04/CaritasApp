//
//  SmallCardStructure.swift
//  InicioSesion
//
//  Created by Alumno on 13/09/24.
//

import Foundation

struct RecompensasListResponse: Codable {
    let results: [Recompensa]
}

struct Recompensa : Identifiable, Codable {
    var id: Int {return ID_BENEFICIO}
    var ID_BENEFICIO : Int
    var NOMBRE : String
    var DESCRIPCION : String
    var COSTO : Int
    var NUM_MAX_DISPONIBLES : Int
}
