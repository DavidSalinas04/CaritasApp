import Foundation
//estructura de usuario, igual a base de datos
struct User: Codable {
    let id: Int
    let nombre: String
    let aPaterno: String
    let email: String
    var puntos: Int
    let ocupacion: String
    let eventosAsistidos: Int
    let genero:String
    
    enum CodingKeys: String, CodingKey {
        case id = "ID_USUARIO"
        case nombre = "NOMBRE"
        case aPaterno = "A_PATERNO"
        case email = "EMAIL"
        case puntos = "PUNTOS"
        case ocupacion = "OCUPACION"
        case eventosAsistidos = "NUM_EVENTOS_ASISTIDOS"
        case genero = "GENERO"
        
    }
}


struct UserResponse: Codable {
    let user: User
}
