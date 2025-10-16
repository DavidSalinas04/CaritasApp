
import Foundation

struct CardsListResponse: Codable {
    let results: [Card]
}

struct Card: Identifiable, Codable {
    var id: Int {return ID_EVENTO}
    var ID_EVENTO : Int
    var NOMBRE : String
    var DESCRIPCION : String
    var FECHA : String
    var IMAGEN : String
    var NUM_MAX_ASISTENTES : Int
    var PUNTAJE : Int
}
