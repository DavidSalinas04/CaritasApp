import SwiftUI
import Combine

struct AsistenteResponse: Codable {
    let num_max_asistentes: Int
}

class AsistenteViewModel: ObservableObject {
    @Published var limit: Int = 0
    var idEvento: Int

    init(idEvento: Int) {
        self.idEvento = idEvento
    }
    
    func fetchAsistentes() {
        guard let url = URL(string: "http://10.14.255.63:10206/eventos/asistentes/\(idEvento)") else { return }

        URLSession.shared.dataTask(with: url) { data, response, error in
            if let data = data {
                do {
                    let response = try JSONDecoder().decode(AsistenteResponse.self, from: data)
                    DispatchQueue.main.async {
                        self.limit = response.num_max_asistentes // Usa la clave correcta
                    }
                } catch {
                    print("Error decoding JSON: \(error)")
                }
            } else if let error = error {
                print("Error fetching data: \(error)")
            }
        }.resume()
    }
}
