//
//  BookService.swift
//  tecsupapp
//
//  Created by Alumno Tecsup on 20/11/25.
//

import Foundation
import Alamofire

class BooksService {
    
    func fetchBook(query: String, completion: @escaping ([BookResponse]) -> Void) {
        
        let url = "https://api.itbook.store/1.0/search/\(query)"
        AF.request(url).responseDecodable(of: BookSearchResult.self) { response in
            switch response.result {
            case .success(let result):
                completion(result.books)
            case .failure(_):
                completion([])
            }
        }
    }
}
