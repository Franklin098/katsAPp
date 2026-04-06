//
//  BrowseBreedsViewModel.swift
//  KatFancy
//
//  Created by Franklin Velásquez on 5/04/26.
//

import Observation

@Observable
class BrowseBreedsViewModel {
    
    enum State{
        case loading
        case success(breeds: [Breed])
        case error
    }
    
    var state = State.loading
    
    private static let soundPlayer = SoundPlayer()
    
    func loadBreeds() async {
        state = .loading
        
        do {
            var breeds = try await BreedsLoader.loadBreeds()
            
            // sort with setttings custom configuration
            
            breeds.sort { b1, b2 in
                settings.sortOrder.compare(breed1: b1, breed2: b2)
            }
            
            state = .success(breeds: breeds)
        } catch {
            state = .error
        }
        
//        switch state {
//        case .loading:
//            break
//        case .success (breeds: let breeds):
//            if breeds.isEmpty {
//                BrowseBreedsViewModel.soundPlayer.play(.sadTrombone)
//            } else {
//                BrowseBreedsViewModel.soundPlayer.play(.chime)
//            }
//            break
//        case .error:
//            BrowseBreedsViewModel.soundPlayer.play(.sadTrombone)
//            break
//        }
    }
    
}
