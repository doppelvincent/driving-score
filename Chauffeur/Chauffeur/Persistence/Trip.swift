//
//  Trip.swift
//  Chauffeur
//
//  Created by Vincent Vincent - JobRad on 04.12.26.
//

import Foundation
import SwiftData

@Model
final class Trip {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
