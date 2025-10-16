//
//  CanjeStructure.swift
//  InicioSesion
//
//  Created by Danaé Sánchez on 14/10/24.
//

struct Canje: Codable {
    let costo: Int
    let descripcion: String
    let idBeneficio: Int

    enum CodingKeys: String, CodingKey {
        case costo = "COSTO"
        case descripcion = "DESCRIPCION"
        case idBeneficio = "ID_BENEFICIO"
    }
}

