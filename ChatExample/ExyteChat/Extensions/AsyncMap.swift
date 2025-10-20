//
//  AsyncMap.swift
//
//
//  Created by Alisa Mylnikova on 26.06.2023.
//

import Foundation

extension Sequence {
    func asyncCompactMap<T>(
        _ transform: (Element) async throws -> T?
    ) async rethrows -> [T] {
        var values = [T]()

        for element in self {
            if let el = try await transform(element) {
                values.append(el)
            }
        }

        return values
    }
}
