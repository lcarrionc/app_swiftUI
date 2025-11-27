//
//  RegistroViewModel.swift
//  tecsupapp
//
//  Created by Alumno Tecsup on 27/11/25.
//

import Foundation
import FirebaseAuth
import FirebaseFirestore

class RegisterViewModel: ObservableObject {
    
    @Published var nombre = ""
    @Published var apellido = ""
    @Published var dni = ""
    @Published var fechaNacimiento = Date()
    @Published var email = ""
    @Published var password = ""
    
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var registroExitoso = false
    @Published var isAuthenticated = false
    
    func registrarUsuario() {
        guard !nombre.isEmpty, !apellido.isEmpty, !dni.isEmpty, !email.isEmpty, !password.isEmpty else {
            self.errorMessage = "Por favor completa todos los campos"
            return
        }
        
        self.isLoading = true
        self.errorMessage = nil
        
        Auth.auth().createUser(withEmail: email, password: password) { [weak self] authResult, error in
            guard let self = self else { return }
                    
            if let error = error {
                self.errorMessage = "Error en Auth: \(error.localizedDescription)"
                self.isLoading = false
                return
            }
                    
            if let uid = authResult?.user.uid {
                self.registroEnFirestore(uid: uid)
            }
        }
    }
    
    private func registroEnFirestore(uid: String) {
        let nuevoUsuario = UserProfile(
            id: uid,
            nombre: nombre,
            apellido: apellido,
            dni: dni,
            email: email,
            fechaNacimiento: fechaNacimiento,
            fechaRegistro: Date()
        )
        
        do {
            try Firestore.firestore().collection("users").document(uid).setData(from: nuevoUsuario) { error in
                DispatchQueue.main.async {
                    self.isLoading = false
                    if let error = error {
                        self.errorMessage = "Se creó la cuenta pero falló al guardar datos: \(error.localizedDescription)"
                    } else {
                        print("¡Usuario registrado y datos guardados!")
                        self.registroExitoso = true
                    }
                }
            }
        } catch let error {
            DispatchQueue.main.async {
                self.isLoading = false
                self.errorMessage = "Error al codificar datos: \(error.localizedDescription)"
            }
        }
    }
}
