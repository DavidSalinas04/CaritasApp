//
//  SmallCardView.swift
//  caritas
//
//  Created by Danaé Sánchez on 13/09/24.
//

import SwiftUI

struct RecompensasView: View {
    @ObservedObject var viewModel: AuthViewModel
    @State private var recompensas: [Recompensa] = []
    @State private var loading = true
    @State private var errorMessage: String?
    
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    func callAPIRecompensas() {
        let urlRecompensas = URL(string: "http://10.14.255.63:10206/beneficios")!
        let userId = viewModel.currentUser?.id ?? 0
        let urlCanjes = URL(string: "http://10.14.255.63:10206/canjes/\(userId)")!

        // Primera tarea: obtener recompensas
        let taskRecompensas = URLSession.shared.dataTask(with: urlRecompensas) { data, response, error in
            guard let data = data, error == nil else {
                DispatchQueue.main.async {
                    self.loading = false
                    self.errorMessage = error?.localizedDescription ?? "Unknown error"
                }
                return
            }

            let jsonDecoder = JSONDecoder()
            do {
                let recompensas = try jsonDecoder.decode([Recompensa].self, from: data)

                // Segunda tarea: obtener canjes
                let taskCanjes = URLSession.shared.dataTask(with: urlCanjes) { canjesData, canjesResponse, canjesError in
                    guard let canjesData = canjesData, canjesError == nil else {
                        DispatchQueue.main.async {
                            self.loading = false
                            self.errorMessage = canjesError?.localizedDescription ?? "Unknown error"
                        }
                        return
                    }

                    do {
                        let canjes = try jsonDecoder.decode([Canje].self, from: canjesData) // Cambiar a [Canje]
                        
                        // Aquí puedes extraer los IDs de los beneficios canjeados si es necesario
                        let canjesIds = canjes.map { $0.idBeneficio } // Extraer IDs
                        DispatchQueue.main.async {
                            self.recompensas = recompensas
                            viewModel.recompensasCanjeadas = canjesIds // Usar los IDs
                            self.loading = false
                        }
                    } catch {
                        DispatchQueue.main.async {
                            self.loading = false
                            self.errorMessage = "Decoding error: \(error.localizedDescription)"
                        }
                    }
                }
                taskCanjes.resume()

            } catch {
                DispatchQueue.main.async {
                    self.loading = false
                    self.errorMessage = "Decoding error: \(error.localizedDescription)"
                }
            }
        }
        taskRecompensas.resume()
    }


    var body: some View {
        NavigationView {
            VStack(spacing: 10) {
                
                logoView()
                
                HStack {
                   Text("Mis puntos: \(String(viewModel.currentUser?.puntos ?? 0))")
                       .fontWeight(.bold)
                       .font(.largeTitle)
               }
                .padding(.vertical, 8)
                .frame(maxWidth: .infinity)
                .background(Color(red: 0.0/255, green: 59.0/255, blue: 92.0/255))
                .cornerRadius(8)
                .padding(.top, 8)
                .foregroundColor(Color(.white))
                .padding([.top, .leading, .trailing], 24)

                if loading {
                    ProgressView("Cargando recompensas...")
                        .padding()
                } else if let errorMessage = errorMessage {
                    Text("Error: \(errorMessage)")
                        .foregroundColor(.red)
                        .padding()
                } else {
                    ScrollView {
                        LazyVGrid(columns: columns, spacing: 20) {
                            ForEach(recompensas) { recompensa in
                                SmallCardView(viewModel: viewModel, recompensa: recompensa)
                            }
                        }
                        .padding(.all, 24.0)
                    }
                    .padding(.top, 0.01)
                }

                Spacer()
            }
            .background(Color(red: 228/255, green: 235/255, blue: 230/255))
            .onAppear {
                callAPIRecompensas()
            }
        }
    }
}

struct RecompensasView_Previews: PreviewProvider {
    static var previews: some View {
        RecompensasView(viewModel: AuthViewModel())
    }
}
