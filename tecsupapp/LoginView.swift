//
//  LoginView.swift
//  tecsupapp
//
//  Created by Alumno Tecsup on 6/11/25.
//

import SwiftUI

struct RoundButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding()
            .frame(maxWidth: .infinity)
            .background(Color.blue)
            .foregroundColor(Color.white)
            .cornerRadius(12)
            .scaleEffect(configuration.isPressed ? 0.95 : 1.0)
            .padding(.horizontal)
    }
}

struct LoginView: View {
    
    @StateObject private var viewModel = LoginViewModel()
    @State private var goToBook = false
    
    var body: some View {
        NavigationStack {
            VStack {
                Image(systemName: "person.circle.fill")
                    .resizable()
                    .frame(width: 80, height: 80)
                    .padding(.bottom, 10)
                
                Text("Iniciar Sesión").font(.largeTitle).padding()
                
                TextField("Correo", text: $viewModel.email)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .keyboardType(.emailAddress)
                    .textInputAutocapitalization(.never)
                    .padding()
                
                SecureField("Contraseña", text: $viewModel.password)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .textInputAutocapitalization(.never)
                    .padding()
                
                Button("Ingresar") {
                    viewModel.login()
                }
                .buttonStyle(RoundButtonStyle())
                .padding()
                
                .alert(isPresented: $viewModel.showAlert) {
                    Alert(
                        title: Text("Error al iniciar sesión"),
                        message: Text("El correo o la contraseña ingresados no fueron correctos. Intenta de nuevo."),
                        dismissButton: .default(Text("Aceptar"))
                    )
                }
                
                NavigationLink(destination: RegisterView()) {
                    Text("¿No tienes cuenta? Regístrate")
                        .foregroundColor(.blue)
                        .padding(.top, 10)
                }
                
                .onChange(of: viewModel.isAuthenticated) { loggedIn in
                    if loggedIn {
                        goToBook = true
                    }
                }
                
                .navigationDestination(isPresented: $goToBook) {
                    BookListView()
                }
                
            }
            .padding()
        }
    }
}

#Preview {
    LoginView()
}
