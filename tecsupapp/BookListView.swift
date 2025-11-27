//
//  BookListView.swift
//  tecsupapp
//
//  Created by Alumno Tecsup on 6/11/25.
//

import SwiftUI

struct BookListView: View {
    
    @StateObject private var viewModel = BookViewModel()
    
    var body: some View {
        
        NavigationStack {
            List(viewModel.books) { book in
                NavigationLink {
                    // print("ir a pantalla detalle")
                } label: {
                    HStack {
                        Image(book.imageName)
                            .resizable()
                            .frame(width: 50, height: 70)
                            .cornerRadius(5)
                        VStack(alignment: .leading) {
                            Text(book.title).font(.headline)
                            Text(book.author).font(.subheadline)
                            Text(book.genre).font(.caption).foregroundStyle(.gray)
                        }
                    }
                }
            }
            .navigationTitle("Libros")
        }
        
    }
}

#Preview {
    BookListView()
}
