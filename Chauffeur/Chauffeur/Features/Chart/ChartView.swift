//
//  ChartView.swift
//  Chauffeur
//
//  Created by Vincent Vincent - JobRad on 06.12.26.
//

import Charts
import SwiftUI

private struct SamplePoint: Identifiable {
    let id = UUID()
    let timestamp: Date
    let x: Double
    let y: Double
    let z: Double
}

struct ChartView: View {
    let x: Double
    let y: Double
    let z: Double
    let thresholdX: Double
    let thresholdY: Double
    let thresholdZ: Double
    var windowDuration: TimeInterval = 3.0
    var minBound: Double = 2.0

    @State private var samples: [SamplePoint] = []

    private var dynamicRange: ClosedRange<Double> {
        let maxSample = samples.reduce(0.0) { currentMax, sample in
            max(currentMax, abs(sample.x), abs(sample.y), abs(sample.z))
        }

        let highest = max(
            maxSample,
            abs(thresholdX),
            abs(thresholdY),
            abs(thresholdZ),
            minBound
        )
        let padded = ceil(highest * 1.2)

        return -padded...padded
    }

    var body: some View {
        TimelineView(.animation) { context in
            let now = context.date
            let windowStart = now.addingTimeInterval(-windowDuration)

            Chart {
                ForEach(samples) { sample in
                    LineMark(
                        x: .value("Time", sample.timestamp),
                        y: .value("G", sample.x)
                    )
                    .foregroundStyle(by: .value("Axis", "X"))

                    LineMark(
                        x: .value("Time", sample.timestamp),
                        y: .value("G", sample.y)
                    )
                    .foregroundStyle(by: .value("Axis", "Y"))

                    LineMark(
                        x: .value("Time", sample.timestamp),
                        y: .value("G", sample.z)
                    )
                    .foregroundStyle(by: .value("Axis", "Z"))
                }

                RuleMark(y: .value("Threshold", thresholdX))
                    .foregroundStyle(.red)
                    .lineStyle(StrokeStyle(lineWidth: 2, dash: [5, 5]))
                    .annotation(
                        position: .top,
                        alignment: .leading,
                        overflowResolution: .init(x: .fit, y: .fit)
                    ) {
                        Text(String(format: "Peak X: %.2f G", thresholdX))
                            .font(.caption)
                            .bold()
                            .foregroundStyle(.red)
                    }

                RuleMark(y: .value("Threshold", thresholdY))
                    .foregroundStyle(.green)
                    .lineStyle(StrokeStyle(lineWidth: 2, dash: [5, 5]))
                    .annotation(
                        position: .top,
                        alignment: .leading,
                        overflowResolution: .init(x: .fit, y: .fit)
                    ) {
                        Text(String(format: "Peak Y: %.2f G", thresholdY))
                            .font(.caption)
                            .bold()
                            .foregroundStyle(.green)
                    }

                RuleMark(y: .value("Threshold", thresholdZ))
                    .foregroundStyle(.blue)
                    .lineStyle(StrokeStyle(lineWidth: 2, dash: [5, 5]))
                    .annotation(
                        position: .top,
                        alignment: .leading,
                        overflowResolution: .init(x: .fit, y: .fit)
                    ) {
                        Text(String(format: "Peak Z: %.2f G", thresholdZ))
                            .font(.caption)
                            .bold()
                            .foregroundStyle(.blue)
                    }
            }
            .chartForegroundStyleScale([
                "X": .red,
                "Y": .green,
                "Z": .blue,
            ])
            .chartXScale(domain: windowStart...now)
            .chartXAxis {
                AxisMarks(values: .stride(by: .second, count: 1)) {
                    AxisGridLine()
                    AxisValueLabel(format: .dateTime.hour().minute().second())
                }
            }
            .chartYScale(domain: dynamicRange)
            .chartPlotStyle { plotArea in
                plotArea.clipped()
            }
            .frame(height: 250)
            .padding(.vertical, 12)
            .padding(.horizontal)
            .drawingGroup()
        }
        .onChange(of: [x, y, z]) {
            let now = Date.now
            samples.append(SamplePoint(timestamp: now, x: x, y: y, z: z))

            // Prune samples older than the visible window (+0.5s buffer so lines don't snap off)
            let cutoff = now.addingTimeInterval(-(windowDuration + 0.5))
            samples.removeAll { $0.timestamp < cutoff }
        }
    }
}
