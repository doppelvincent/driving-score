//
//  MotionService.swift
//  Chauffeur
//

import CoreMotion

/// Real sensor data from CoreMotion.
final class MotionService: MotionProviding {
    private let manager = CMMotionManager()
    private var generation = 0

    var isAvailable: Bool { manager.isDeviceMotionAvailable }
    let isSimulated = false

    func samples() -> AsyncStream<MotionSample> {
        AsyncStream(bufferingPolicy: .bufferingNewest(50)) { continuation in
            guard isAvailable else {
                continuation.finish()
                return
            }

            generation += 1
            let current = generation
            manager.deviceMotionUpdateInterval = 1.0 / 50.0

            // CoreMotion calls this off the main thread, so it must be @Sendable.
            manager.startDeviceMotionUpdates(to: OperationQueue()) { @Sendable motion, _ in
                guard let motion else { return }
                continuation.yield(MotionSample(
                    timestamp: motion.timestamp,
                    x: motion.userAcceleration.x,
                    y: motion.userAcceleration.y,
                    z: motion.userAcceleration.z,
                    gravityX: motion.gravity.x,
                    gravityY: motion.gravity.y,
                    gravityZ: motion.gravity.z
                ))
            }

            continuation.onTermination = { [weak self] _ in
                Task { @MainActor [weak self] in self?.stop(generation: current) }
            }
        }
    }

    /// Ignores a late stop from an old stream, so it can't end a newer one.
    private func stop(generation: Int) {
        guard generation == self.generation else { return }
        manager.stopDeviceMotionUpdates()
    }
}
