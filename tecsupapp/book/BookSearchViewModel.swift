//
//  BookSearchViewModel.swift
//  tecsupapp
//
//  Created by Alumno Tecsup on 20/11/25.
//

import Foundation
import Combine

class BookSearchViewModel: ObservableObject {
    
    @Published var books: [BookResponse] = []
    @Published var searchText: String = ""
    @Published var isLoading: Bool = false
    
    private let service = BooksService()
    
    func loadBooks() {
        guard !searchText.isEmpty else {
            books = []
            return
        }
        
        isLoading = true
        service.fetchBook(query: searchText) { [weak self] books in
            DispatchQueue.main.async {
                self?.books = books
                    self?.isLoading = false
            }
        }
    }
}
