//
//  retosStruct.swift
//  InicioSesion
//
//  Created by Victoria Marin on 14/10/24.
//

import Foundation

struct Reto: Identifiable, Codable {
    let id: Int
    let nombre: String
    let descripcion: String
    let puntaje: Int

    enum CodingKeys: String, CodingKey {
        case id = "ID_RETO"
        case nombre = "NOMBRE"
        case descripcion = "DESCRIPCION"
        case puntaje = "PUNTAJE"
    }
}

class RetoViewModel: ObservableObject {
    @Published var retos: [Reto] = []
    
    init() {
        fetchRetos()
    }
    
    // Function to fetch retos from the Flask API
    func fetchRetos() {
        guard let url = URL(string: "http://10.14.255.63:10206/retos") else {
            print("Invalid URL")
            return
        }
        
        URLSession.shared.dataTask(with: url) { (data, response, error) in
            if let error = error {
                print("Error fetching data: \(error)")
                return
            }
            
            if let data = data {
                do {
                    let retos = try JSONDecoder().decode([Reto].self, from: data)
                    print("Fetched retos: \(retos)") // Debug print
                    DispatchQueue.main.async {
                        self.retos = retos
                    }
                } catch {
                    print("Error decoding JSON: \(error)") // Debug print
                }
            } else {
                print("No data received")
            }
        }.resume()
    }
}
