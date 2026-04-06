//
//  MainTabView.swift
//  KatFancy
//
//  Created by Franklin Velásquez on 5/04/26.
//

import SwiftUI

struct MainTabView: View {
    
    var body: some View {
        TabView{
            BrowseBreedsView()
                .tabItem {
                    Image(systemName: "pawprint.fill")
                    Text("Browse")
                }
            
            SettingsView()
                .tabItem{
                    Image(systemName: "gearshape.2.fill")
                    Text("Settings")
                }
        }
    }
}


#Preview {
    MainTabView()
}
