//
//  Settings.swift
//  KatFancy
//
//  Created by Franklin Velásquez on 5/04/26.
//

import Observation

@Observable
class Settings {
    var sortOrder = SortOrder.name
}

let settings = Settings()
