//
//  AppDependencies.swift
//  Chauffeur
//

/// The one place that decides which service implementations the app uses.
struct AppDependencies {
    let motion: any MotionProviding

    static func live() -> AppDependencies {
        #if targetEnvironment(simulator)
        AppDependencies(motion: SimulatedMotionService())
        #else
        AppDependencies(motion: MotionService())
        #endif
    }
}
