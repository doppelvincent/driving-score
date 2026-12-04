//
//  SimulatedMotionService.swift
//  Chauffeur
//

import Foundation

/// Made-up wave data for the Simulator and previews, which have no motion sensors.
final class SimulatedMotionService: MotionProviding {
    let isAvailable = true
    let isSimulated = true

    func samples() -> AsyncStream<MotionSample> {
        AsyncStream(bufferingPolicy: .bufferingNewest(50)) { continuation in
            let task = Task {
                while !Task.isCancelled {
                    let time = ProcessInfo.processInfo.systemUptime
                    continuation.yield(MotionSample(
                        timestamp: time,
                        x: 0.20 * sin(time),
                        y: 0.30 * sin(time * 0.7),
                        z: 0.05 * sin(time * 3),
                        gravityX: 0, gravityY: -0.71, gravityZ: -0.70
                    ))
                    try? await Task.sleep(for: .milliseconds(20))
                }
                continuation.finish()
            }
            continuation.onTermination = { _ in task.cancel() }
        }
    }
}
