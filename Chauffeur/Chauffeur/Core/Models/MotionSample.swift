//
//  MotionSample.swift
//  Chauffeur
//
//  Created by Vincent Vincent - JobRad on 04.12.26.
//

import Foundation

nonisolated struct MotionSample: Sendable {
    let timestamp: TimeInterval
    let x, y, z: Double                       // userAcceleration, in G
    let gravityX, gravityY, gravityZ: Double  // direction of gravity, in G

    /// Overall strength of the movement, regardless of direction.
    var magnitude: Double { (x * x + y * y + z * z).squareRoot() }
}
