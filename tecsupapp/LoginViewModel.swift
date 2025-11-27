//
//  LoginViewModel.swift
//  tecsupapp
//
//  Created by Alumno Tecsup on 6/11/25.
//

import Foundation
import FirebaseAuth

class LoginViewModel: ObservableObject {
    
    @Published var email = ""
    @Published var password = ""
    @Published var isAuthenticated = false
    @Published var showAlert = false
    @Published var errorMessage = ""
    
    func login() {
        if email.isEmpty || password.isEmpty {
            self.errorMessage = "Por favor ingrese correo y contraseña"
            self.showAlert = true
            return
        }
        
        Auth.auth().signIn(withEmail: email, password: password) { [weak self] authResult, error in
            guard let self = self else { return }
            
            DispatchQueue.main.async {
                if let error = error {
                    self.errorMessage = error.localizedDescription
                    self.showAlert = true
                    self.isAuthenticated = false
                } else {
                    print("Usuario Logueado: \(authResult?.user.uid ?? "")")
                    self.isAuthenticated = true
                }
            }
        }
    }
    
    func logout() {
        do {
            try Auth.auth().signOut()
            isAuthenticated = false
        } catch {
            print("Error al iniciar sesión")
        }
    }
    
}
