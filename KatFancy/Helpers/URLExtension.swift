//
//  URLExtension.swift
//  KatFancy
//
//  Created by Franklin Velásquez on 5/04/26.
//

import Foundation

extension URL {
    static func couldNotInit(urlString: String) -> String {
        "Could not initialize URL from: \(urlString)"
    }
}
