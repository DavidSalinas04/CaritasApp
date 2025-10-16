//
//  Estructura.swift
//  caritas
//
//  Created by Angela Pesina on 26/08/24.
//

import Foundation

struct Card : Identifiable {
    var id = UUID()
    var title : String
    var description : String
    var time : Date
    var limit : Int
    var imageName: String
}

