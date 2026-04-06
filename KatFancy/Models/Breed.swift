//
//  Breed.swift
//  KatFancy
//
//  Created by Franklin Velásquez on 5/04/26.
//

import Foundation


struct Breed: Decodable, Identifiable {
    
    var id: String { name }
    let name: String
    let knownFor: String
    let popularity: Int
    let photoUrl: URL
    let infoUrl: URL
    let credit: String
    let license: License
    let description: String
}
