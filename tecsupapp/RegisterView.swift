//
//  RegisterView.swift
//  tecsupapp
//
//  Created by Alumno Tecsup on 27/11/25.
//

import SwiftUI

struct RegisterView: View {
    @StateObject private var viewModel = RegisterViewModel()
    @Environment(\.dismiss) var dismiss
    @State private var goToBook = false
    
    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Datos Personales")) {
                    TextField("Nombre", text: $viewModel.nombre)
                    TextField("Apellido", text: $viewModel.apellido)
                    TextField("DNI", text: $viewModel.dni).keyboardType(.numberPad)
                    DatePicker("F. Nacimiento", selection: $viewModel.fechaNacimiento, displayedComponents: .date)
                }
                
                Section(header: Text("Cuenta")) {
                    TextField("Correo", text: $viewModel.email)
                        .keyboardType(.emailAddress)
                        .textInputAutocapitalization(.never)
                    SecureField("Contraseña", text: $viewModel.password)
                        .textInputAutocapitalization(.never)
                    
                    if let error = viewModel.errorMessage {
                        Text(error)
                            .foregroundColor(.red)
                            .font(.caption)
                    }
                    
                    Button(action: {
                        viewModel.registrarUsuario()
                    }) {
                        if viewModel.isLoading {
                            ProgressView()
                        } else {
                            Text("Registrarse")
                                .frame(maxWidth: .infinity)
                                .bold()
                        }
                    }
                    .buttonStyle(RoundButtonStyle())
                    .disabled(viewModel.isLoading)
                }
            }
            .navigationTitle("Crear Cuenta")
            
            .navigationDestination(isPresented: $goToBook) {
                BookListView()
                    .navigationBarBackButtonHidden(true)
            }
            
            .alert("¡Éxito!", isPresented: $viewModel.registroExitoso) {
                Button("Aceptar") {
                    goToBook = true
                }
            } message: {
                Text("Tu cuenta ha sido creada correctamente.")
            }
        }
    }
}

#Preview {
    RegisterView()
}
