//
//  BreedDetailsView.swift
//  KatFancy
//
//  Created by Franklin Velásquez on 5/04/26.
//

import SwiftUI

struct BreedDetailsView: View {
    
    let breed: Breed
    @Environment(\.openURL) var openURL
    private let photoSize: CGFloat = 250.0
    
    var body: some View {
        VStack {
            AsyncImage(url: breed.photoUrl){
                image in
                
                image
                    .resizable()
                    .scaledToFill()
            } placeholder: {
                Image(systemName: "pawprint.fill")
                    .resizable()
                    .scaledToFit()
            }
            .frame(width: photoSize, height: photoSize)
            
            ScrollView {
                Text(breed.description)
            }
            
            Spacer()
            
            Text("Photo Credit: \(breed.credit)")
            
            Spacer()
            
            HStack{
                
                Button("Show License"){
                    openURL(breed.license.url)
                }
                
                Spacer()
                
                Button("View in Wikipedia"){
                    openURL(breed.infoUrl)
                }
            }
            
        }.navigationTitle(breed.name)
            .padding()
        
    }
}
//
//#Preview {
//    BreedDetailsView(breed: Breed(name:"Test", knownFor: "Test", popularity: 0, photoUrl: URL(string: "https://example.com")!, infoUrl: URL(string: "https://example.com")!, credit: "Test", license: License(from: URL(string: "https://example.com")! as! Decoder), description: "Test"))
//}
