//
//  BookViewModel.swift
//  tecsupapp
//
//  Created by Alumno Tecsup on 6/11/25.
//

import Foundation

struct Book: Identifiable {
    let id = UUID()
    let imageName: String
    let author: String
    let title: String
    let description: String
    let genre: String
}

class BookViewModel: ObservableObject {
    
    @Published var books: [Book] = []
    
    init() {
        loadData()
    }
    
    func loadData() {
        books = [
            Book(imageName: "harry1", author: "JK Rowling", title: "Harry Potter: La piedra filosofal", description: "Un joven mago no tiene padres y se pelea con el malo y al final gana el torneo de Quidditch.", genre: "Ficción"),
            Book(imageName: "harry2", author: "JK Rowling", title: "Harry Potter: La piedra filosofal", description: "Un joven mago no tiene padres y se pelea con el malo y al final gana el torneo de Quidditch.", genre: "Ficción"),
            Book(imageName: "harry3", author: "JK Rowling", title: "Harry Potter: La piedra filosofal", description: "Un joven mago no tiene padres y se pelea con el malo y al final gana el torneo de Quidditch.", genre: "Ficción"),
            Book(imageName: "harry4", author: "JK Rowling", title: "Harry Potter: La piedra filosofal", description: "Un joven mago no tiene padres y se pelea con el malo y al final gana el torneo de Quidditch.", genre: "Ficción"),
            Book(imageName: "harry5", author: "JK Rowling", title: "Harry Potter: La piedra filosofal", description: "Un joven mago no tiene padres y se pelea con el malo y al final gana el torneo de Quidditch.", genre: "Ficción"),
            Book(imageName: "harry6", author: "JK Rowling", title: "Harry Potter: La piedra filosofal", description: "Un joven mago no tiene padres y se pelea con el malo y al final gana el torneo de Quidditch.", genre: "Ficción"),
            Book(imageName: "harry7", author: "JK Rowling", title: "Harry Potter: La piedra filosofal", description: "Un joven mago no tiene padres y se pelea con el malo y al final gana el torneo de Quidditch.", genre: "Ficción")
        ]
    }
    
}
