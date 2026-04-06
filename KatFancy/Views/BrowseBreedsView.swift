//
//  BrowseBreedsView.swift
//  KatFancy
//
//  Created by Franklin Velásquez on 5/04/26.
//

import SwiftUI

struct BrowseBreedsView: View {
    
    var viewModel = BrowseBreedsViewModel()
    private let photoDimension: CGFloat = 150
    
    var body: some View {
        
        NavigationStack{
            
            Group{
                switch viewModel.state{
                case .loading:
                    ProgressView()
                case .error:
                    ErrorRetryView(message: "An error occured during breed fetching", viewModel: viewModel)
                case .success(let breeds):
                    if !breeds.isEmpty{
                        list(of: breeds)
                            .refreshable {
                                await viewModel.loadBreeds()
                            }
                    } else {
                        ErrorRetryView(message: "Empy list of breeds", viewModel: viewModel)
                    }
                }
            }
            .navigationTitle("Cat Breeds")
        }
        
            .task {
                await viewModel.loadBreeds()
            }
    }
    
    func list(of breeds: [Breed]) -> some View {
        List(breeds) { breed in
            NavigationLink{
                BreedDetailsView(breed: breed)
            } label: {
                HStack {
                    VStack(alignment: .leading){
                        Text(breed.name)
                            .font(.headline)
                        Text(breed.knownFor)
                        Text("Popularity: \(breed.popularity)")
                    }
                    
                    Spacer()
                    
                    AsyncImage(url: breed.photoUrl) { image in
                        image
                            .resizable()
                            .scaledToFill()
                    } placeholder: {
                        Image(systemName: "pawprint.fill")
                            .resizable()
                            .scaledToFit()
                    }
                    
                }.padding()
            }
            
        }
    }
}

#Preview {
    BrowseBreedsView()
}
