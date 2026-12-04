//
//  DebugViewModel.swift
//  Chauffeur
//
//  Created by Vincent Vincent - JobRad on 04.12.26.
//

import Foundation
import Observation

@Observable
final class DebugViewModel {
    private(set) var latest: MotionSample?
    private(set) var peakX = 0.0
    private(set) var peakY = 0.0
    private(set) var peakZ = 0.0
    private(set) var peakTotal = 0.0
    private(set) var sampleRate = 0.0
    private(set) var isRunning = false

    private let motion: any MotionProviding
    private var recentTimestamps: [TimeInterval] = []

    init(motion: any MotionProviding) { self.motion = motion }

    var status: String {
        if !motion.isAvailable { return "Sensor not available" }
        if !isRunning { return "Stopped" }
        return motion.isSimulated ? "Running (simulated)" : "Running"
    }

    func toggleRunning() {
        isRunning.toggle()
        if !isRunning { sampleRate = 0 }
    }

    func resetPeaks() {
        peakX = 0
        peakY = 0
        peakZ = 0
        peakTotal = 0
    }

    func start() async {
        guard isRunning else { return }
        recentTimestamps.removeAll()
        for await sample in motion.samples() { receive(sample) }
    }

    private func receive(_ sample: MotionSample) {
        latest = sample

        // Peaks ignore the direction: -0.3 G counts the same as +0.3 G.
        peakX = max(peakX, abs(sample.x))
        peakY = max(peakY, abs(sample.y))
        peakZ = max(peakZ, abs(sample.z))
        peakTotal = max(peakTotal, sample.magnitude)

        // Average rate over the last 50 samples.
        recentTimestamps.append(sample.timestamp)
        if recentTimestamps.count > 50 { recentTimestamps.removeFirst() }
        if let first = recentTimestamps.first, sample.timestamp > first {
            sampleRate = Double(recentTimestamps.count - 1) / (sample.timestamp - first)
        }
    }
}
