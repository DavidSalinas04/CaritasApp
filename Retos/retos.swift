import SwiftUI

struct HomeView: View {
    @ObservedObject var viewModel = RetoViewModel()
    @State private var selectedImage: UIImage?
    @State var showPicker = false

    var body: some View {
        NavigationView {
            VStack {
                HStack {
                    Spacer()
                    
                    Text("Retos")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(Color(red: 0/255, green: 59/255, blue: 92/255))
                    
                    Spacer()
                }
                .padding(.horizontal)
                .padding(.top, 20)
                
                ScrollView {
                    // Banners de info
                    HStack {
                        BannerView(title: "Vida fit", imageName: "figure.run", description: """
    1. Ejercicio regular: Realiza 150 minutos de actividad física a la semana, combinando cardio y fuerza.
    
    2. Dieta balanceada: Incorpora proteínas magras, frutas y verduras en tu alimentación.
    
    3. Hidratación: Bebe al menos 2 litros de agua diariamente.
    
    4. Sueño adecuado: Duerme entre 7-9 horas cada noche.
    
    5. Constancia: Mantén una rutina saludable y equilibrada.
    """)
                            .background(Color(red: 0/255, green: 59/255, blue: 92/255))
                            .cornerRadius(10)
                        
                        BannerView(title: "Cuida tu salud", imageName: "heart.fill", description: """
                            1. Exámenes anuales: Programa un chequeo médico anual para evaluar tu estado general.
                            
                            2. Control de presión arterial: Monitorea tu presión regularmente, especialmente con antecedentes familiares.
                            
                            3. Análisis de sangre: Realiza análisis para controlar colesterol y azúcar en sangre.
                            
                            4. Chequeo dental: Visita al dentista cada seis meses para una buena salud bucal.
                            
                            5. Exámenes de visión: Haz revisiones oculares cada 1-2 años o según sea necesario.
                            
                            6. Salud mental: Habla con un profesional si sientes estrés o ansiedad.
                            """)
                            .background(Color(red: 0/255, green: 59/255, blue: 92/255))
                            .cornerRadius(10)
                    }
                    .padding()
                    
                    // Sección de retos
                    VStack(alignment: .leading) {
                        Text("Retos")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(Color(red: 0/255, green: 59/255, blue: 92/255))
                            .padding(.leading)
                        
                        if viewModel.retos.isEmpty {
                            Text("No hay retos disponibles")
                                .font(.subheadline)
                                .padding()
                        } else {
                            ForEach(viewModel.retos) { reto in
                                ActivityView(time: "", title: reto.nombre, detail: reto.descripcion, score: reto.puntaje, imageName: "star.fill")
                            }
                        }
                    }
                }
            }
            .background(Color(red: 228/255, green: 235/255, blue: 230/255))
        }
    }
}

struct ActivityView: View {
    var time: String
    var title: String
    var detail: String
    var score: Int
    var imageName: String
    
    var body: some View {
        NavigationLink(destination: ActivityDetailView(title: title, description: detail, score: score)) {
            HStack {
                Image(systemName: "star.fill")
                    .resizable()
                    .frame(width: 30, height: 30)
                    .foregroundColor(.purple)
                    .padding(.leading)
                
                VStack(alignment: .leading) {
                    Text(title)
                        .font(.headline)
                        .foregroundColor(Color(red: 0/255, green: 59/255, blue: 92/255))
                    
                    if !detail.isEmpty {
                        Text(detail)
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }
                    
                    Text("Puntos: \(score)")
                        .font(.subheadline)
                        .foregroundColor(.blue)
                }
                Spacer()
            }
            .padding(.vertical)
            .background(Color.white)
            .cornerRadius(10)
            .shadow(radius: 2)
            .padding(.horizontal)
        }
    }
}

struct ActivityDetailView: View {
    var title: String
    var description: String
    var score: Int
    @State private var selectedImage: UIImage?
    @State var showPicker = false
    @State var showCamera = false
    
    var body: some View {
        VStack {
            Image(systemName: "star.fill")
                .resizable()
                .scaledToFit()
                .frame(height: 100)
                .padding()
            
            Text(title)
                .font(.largeTitle)
                .fontWeight(.bold)
                .foregroundColor(Color(red: 0/255, green: 59/255, blue: 92/255))
                .padding(.top)
            
            Text(description)
                .font(.body)
                .padding()
            
            Text("Puntaje: \(score)")
                .font(.headline)
                .padding(.top, 10)
            
            Text("Sube tu evidencia:")
                .font(.headline)
                .padding(.top, 10)
            
            HStack {
                //                Button("Abrir Cámara") {
                //                    showCamera.toggle()
                //                }
                //                .sheet(isPresented: $showCamera) {
                //                    CameraPickerView(selectedImage: $selectedImage)
                //                        .ignoresSafeArea()
                //                }
                //                .font(.headline)
                //                .fontWeight(.bold)
                //                .padding()
                //                .frame(maxWidth: .infinity)
                //                .background(Color(red: 0/255, green: 59/255, blue: 92/255)) // Custom background color
                //                .foregroundColor(.white) // Custom text color
                //                .cornerRadius(8) // Rounded corners
                //                .padding()
                if (selectedImage != nil){
                    Image(uiImage: selectedImage!)
                        .resizable(resizingMode: .stretch)
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 350)
                }
                
                Button("Abrir Cámara") {
                    showCamera.toggle()
                }
                .sheet(isPresented: $showCamera, content: {
                    CameraPickerView(selectedImage: $selectedImage).ignoresSafeArea()
                })
                .font(.headline)
                .fontWeight(.bold)
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color(red: 0/255, green: 59/255, blue: 92/255)) // Custom background color
                .foregroundColor(.white) // Custom text color
                .cornerRadius(8) // Rounded corners
                .padding()
            }

            Spacer()
        }
        .navigationBarTitle(Text(title), displayMode: .inline)
    }
}

struct BannerView: View {
    var title: String
    var imageName: String
    var description: String
    
    var body: some View {
        NavigationLink(destination: BannerDetailView(title: title, description: description, imageName: imageName)) {
            VStack(alignment: .leading) {
                Text(title)
                    .font(.headline)
                    .foregroundColor(.white)
                    .padding(.top)
                
                Spacer()
                
                Image(systemName: imageName)
                    .resizable()
                    .scaledToFit()
                    .foregroundColor(.white)
                    .frame(height: 60)
                    .padding(.bottom)
            }
            .frame(width: 150, height: 100)
            .padding()
            .background(Color(red: 0/255, green: 59/255, blue: 92/255))
            .cornerRadius(10)
        }
    }
}

struct BannerDetailView: View {
    var title: String
    var description: String
    var imageName: String
    
    var body: some View {
        VStack {
            Image(systemName: imageName)
                .resizable()
                .scaledToFit()
                .frame(height: 150)
                .padding()
            
            Text(title)
                .font(.largeTitle)
                .fontWeight(.bold)
                .foregroundColor(Color(red: 0/255, green: 59/255, blue: 92/255))
                .padding(.top)
            
            Text(description)
                .font(.body)
                .padding()
            
            Spacer()
        }
        .navigationBarTitle(Text(title), displayMode: .inline)
    }
}
