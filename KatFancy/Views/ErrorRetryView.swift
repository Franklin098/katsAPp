//
//  ErrorRetryView.swift
//  KatFancy
//
//  Created by Franklin Velásquez on 5/04/26.
//

import SwiftUI

struct ErrorRetryView: View {
    
    let message: String
    let viewModel: BrowseBreedsViewModel
    
    var body: some View {
        VStack{
            Text(message)
                .padding()
            
            Spacer()
                .frame(height: Layout.standard)
            
            Button("Retry"){
                Task {
                    await viewModel.loadBreeds()
                }
            }
        }
    }
}

#Preview {
    ErrorRetryView(message: "test message", viewModel: BrowseBreedsViewModel())
}
