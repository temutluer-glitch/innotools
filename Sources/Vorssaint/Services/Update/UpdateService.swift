// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (C) 2026 Vorssaint
// InnoTools: geaenderte Fassung, Internetzugriff entfernt (2026-12-22).

import Combine
import Foundation

/// InnoTools never looks for, downloads or installs an update by itself. New
/// versions come from the private repository, after a review. The type stays
/// because the panel, the menu bar and the island observe its state.
final class UpdateService: ObservableObject {
    static let shared = UpdateService()

    enum State: Equatable {
        case idle
        case checking
        case upToDate
        case available(version: String)
        case downloading(progress: Double?)
        case installing
        case failed(String)
    }

    @Published private(set) var state: State = .idle
    let lastChecked: Date? = nil
    let availableNotes: String? = nil
    var autoCheckEnabled: Bool { get { false } set {} }
    var includeBetaUpdates: Bool { get { false } set {} }

    private init() {}

    func startAutomaticChecks() {}
    func check(manual: Bool) {}
    func checkIfStale(maxAge: TimeInterval = 0) {}
    func downloadAndInstall() {}
}
