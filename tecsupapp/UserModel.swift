//
//  UserModel.swift
//  tecsupapp
//
//  Created by Alumno Tecsup on 27/11/25.
//

import Foundation

struct UserProfile: Codable {
    let id: String
    let nombre: String
    let apellido: String
    let dni: String
    let email: String
    let fechaNacimiento: Date
    let fechaRegistro: Date
}
