//
//  UserStruct.swift
//  InicioSesion
//
//  Created by Victoria Marin on 26/08/24.
//

import Foundation

struct User: Identifiable, Codable{
    let id: String
    let nombre : String
    let email : String
    let password : String
}

extension User{
    static var testUser = User(id: "3", nombre: "Victoria", email: "Victoria@gmail.com", password: "123secreto")
}
