//
//  MotionProviding.swift
//  Chauffeur
//
//  Created by Vincent Vincent - JobRad on 04.12.26.
//

import Foundation

protocol MotionProviding {
    var isAvailable: Bool { get }
    var isSimulated: Bool { get }

    /// Live samples. Updates stop when the consuming task is cancelled.
    func samples() -> AsyncStream<MotionSample>
}
