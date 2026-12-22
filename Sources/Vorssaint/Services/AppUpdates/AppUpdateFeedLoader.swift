// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (C) 2026 Vorssaint
// InnoTools: geaenderte Fassung, Internetzugriff entfernt (2026-12-22).

import Foundation

/// InnoTools never asks an update feed.
enum AppUpdateFeedLoader {
    static func load(_ url: URL, completion: @escaping (AppUpdateFeedSupport.LoadResult) -> Void) {
        completion(.failed)
    }
}
