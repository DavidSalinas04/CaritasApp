import SwiftUI
import Charts

struct PerfilView: View {
    @ObservedObject var viewModel: AuthViewModel
    @State private var isLoggedOut: Bool = false
    @State private var showLogoutConfirmation: Bool = false  // Estado para mostrar la alerta
    
    // Define the badges and their thresholds in a dictionary
    private let insignias: [(umbral: Int, imagenColor: String, imagenSin: String)] = [
        (1, "1 color", "1 sin"),
        (10, "10 color", "10 sin"),
        (30, "30 color", "30 sin"),
        (50, "50 color", "50 sin"),
        (100, "100 color", "100 sin")
    ]
    
    var body: some View {
        NavigationStack{
            ZStack {
                // Background color
                Color(red: 228/255, green: 235/255, blue: 230/255)
                    .edgesIgnoringSafeArea(.all)
                
                VStack {
                    HStack {
                        Spacer()
                        Image("Puntos")
                            .resizable(resizingMode: .stretch)
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 40.0, height: 40.0)
                        Text("\(viewModel.currentUser?.puntos ?? 0)")
                            .padding(.trailing, 30.0)
                    }
                    .padding(.top)
                    
                    Text("MI PERFIL")
                        .font(.largeTitle)
                        .fontWeight(.medium)
                        .foregroundColor(Color(red: 0, green: 156/255, blue: 166/255))
                        .padding(.top, 5)
                        .padding(.bottom, 20)
                    
                    HStack {
                        ZStack {
                            Circle()
                                .frame(width: 130.0, height: 130.0)
                                .padding(.trailing)
                                .foregroundColor(Color(red:136/255, green: 139/255, blue: 141/255))
                            if (viewModel.currentUser?.genero == "M"){
                                Image("Perfil")
                                    .resizable(capInsets: EdgeInsets(), resizingMode: .stretch)
                                    .aspectRatio(contentMode: .fit)
                                    .frame(width: 150.0, height: 150.0)
                                    .offset(y: -20)
                            }else{
                                Image("perfil1")
                                    .resizable(capInsets: EdgeInsets(), resizingMode: .stretch)
                                    .aspectRatio(contentMode: .fit)
                                    .frame(width: 155.0, height: 170.0)
                                    .offset(y: -30)
                            }
                        }
                        VStack(alignment: .leading) {
                            Text("\(viewModel.currentUser?.nombre ?? "Sin nombre")")
                                .font(.title2)
                                .fontWeight(.bold)
                            
                            Text("\(viewModel.currentUser?.email ?? "Sin correo")")
                                .font(.title3)
                            
                            Text("\(viewModel.currentUser?.ocupacion ?? "sin ocupacion")")
                                .font(.subheadline)
                        }
                    }
                    ScrollView{
                        VStack(alignment: .leading) {
                            HStack {
                                Text("Insignias")
                                    .font(.title3)
                                    .fontWeight(.semibold)
                            }
                            .padding(3.0)
                            
                            GeometryReader { geometry in
                                HStack(spacing: 15) {
                                    ForEach(insignias, id: \.umbral) { insignia in
                                        Image(viewModel.currentUser?.eventosAsistidos ?? 0 >= insignia.umbral ? insignia.imagenColor : insignia.imagenSin)
                                            .resizable()
                                            .scaledToFit()
                                            .frame(width: min(geometry.size.width / CGFloat(insignias.count), 60), height: 60)
                                    }
                                }
                            }
                            .padding([.top, .leading], 1.0)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.leading)
                        .padding(.bottom,30)

                        
                        NavigationLink(destination: LeaderboardView()) {
                            Text("Ver Leaderboard")
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundColor(.white) // Cambia el texto a blanco
                                .padding() // Padding interno del texto
                                .background(Color(red: 0, green: 156/255, blue: 166/255)) // Fondo color
                                .cornerRadius(30) // Bordes redondeados
                                .shadow(radius: 5) // Sombra para el botón
                                .padding(.top, 50) // Espaciado superior
                        }
                        
                        MonthlyEventsChartView(viewModel: viewModel)
                        
                        
        
                        
                    }
                    
                    Button(action: {
                        showLogoutConfirmation = true  // Mostrar la alerta de confirmación
                    }) {
                        Text("Cerrar sesión")
                            .font(.title3)
                            .fontWeight(.bold)
                            .padding()
                            .background(Color(red: 209/255, green: 224/255, blue: 215/255))
                            .foregroundColor(Color.black)
                            .cornerRadius(30)
                    }
                    .alert(isPresented: $showLogoutConfirmation) {
                        Alert(
                            title: Text("Confirmar"),
                            message: Text("¿Estás seguro de que deseas cerrar sesión?"),
                            primaryButton: .destructive(Text("Cerrar sesión")) {
                                viewModel.logout()  // Llama a la función de cierre de sesión
                                isLoggedOut = true  // Cambia el estado para navegar
                            },
                            secondaryButton: .cancel(Text("Cancelar"))
                        )
                    }
                    .background(
                        NavigationLink(destination: LogInView(), isActive: $isLoggedOut) {
                            EmptyView()
                        }
                            .hidden()  // Oculta el NavigationLink
                    )
                    
                    Spacer()
                }
            }
        }
    }
}

#Preview {
    PerfilView(viewModel: AuthViewModel())
}

