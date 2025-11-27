//
//  BookSearchContentView.swift
//  tecsupapp
//
//  Created by Alumno Tecsup on 20/11/25.
//

import SwiftUI

struct BookSearchContentView: View {
    @StateObject private var viewModel = BookSearchViewModel()
    
    var body: some View {
        NavigationView {
            VStack {
                // Campo de búsqueda
                HStack {
                    TextField("Buscar libros (ej: java, python, mongodb)", text: $viewModel.searchText)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .autocapitalization(.none)
                        .padding(.horizontal)
                    
                    Button(action: {
                        viewModel.loadBooks()
                    }) {
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(.white)
                            .padding(10)
                            .background(Color.blue)
                            .cornerRadius(8)
                    }
                    .padding(.trailing)
                }
                .padding(.vertical, 8)
                
                // Lista de resultados
                if viewModel.isLoading {
                    ProgressView("Buscando libros...")
                        .padding()
                } else if viewModel.books.isEmpty && !viewModel.searchText.isEmpty {
                    VStack {
                        Image(systemName: "books.vertical")
                            .font(.system(size: 60))
                            .foregroundColor(.gray)
                            .padding()
                        Text("No se encontraron libros")
                            .foregroundColor(.gray)
                    }
                    .frame(maxHeight: .infinity)
                } else if viewModel.books.isEmpty {
                    VStack {
                        Image(systemName: "magnifyingglass")
                            .font(.system(size: 60))
                            .foregroundColor(.gray)
                            .padding()
                        Text("Busca libros por tema")
                            .foregroundColor(.gray)
                        Text("Ejemplo: java, python, mongodb")
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                    .frame(maxHeight: .infinity)
                } else {
                    List(viewModel.books) { book in
                        HStack(alignment: .top) {
                            AsyncImage(url: URL(string: book.image)) { image in
                                image
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                            } placeholder: {
                                ProgressView()
                            }
                            .frame(width: 60, height: 90)
                            .cornerRadius(8)
                            
                            VStack(alignment: .leading) {
                                Text(book.title)
                                    .font(.headline)
                                Text(book.subtitle)
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)
                                Text(book.price)
                                    .font(.caption)
                                    .foregroundColor(.green)
                            }
                        }
                        .padding(.vertical, 4)
                    }
                }
            }
            .navigationTitle("Buscador de Libros")
        }
    }
}

#Preview {
    BookSearchContentView()
}
