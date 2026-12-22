// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (C) 2026 Vorssaint
// InnoTools: geaenderte Fassung, Internetzugriff entfernt (2026-12-22).

import Combine
import Foundation

/// The speed test needs the internet, so InnoTools has none. The type stays
/// because the network views observe it.
final class SpeedTest: ObservableObject {
    static let shared = SpeedTest()
    enum Phase: Equatable { case idle, failed(String) }
    let phase: Phase = .idle
    let latencyMs: Double? = nil
    let downloadMbps: Double? = nil
    let uploadMbps: Double? = nil
    let isRunning = false
    func start() {}
    func cancel() {}
}
