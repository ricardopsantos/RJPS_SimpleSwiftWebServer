//
//  Helpers.swift
//  SimpleWebServer
//
//  Created by Ricardo Santos on 19/04/2025.
//

import Foundation
import Swifter

let fileURL = Bundle.module.url(forResource: "storage", withExtension: "json")
let storageQueue = DispatchQueue(label: "storageQueue")

final class StorageManager {
    static let shared = StorageManager()
    private init() { }
    
    func load() -> [Item] {
        var items: [Item] = []
        guard let fileURL = fileURL else {
            print("💾 Failed to find storage.json in bundle")
            return items
        }
        do {
            let data = try Data(contentsOf: fileURL)
            items = try JSONDecoder().decode([Item].self, from: data)
        } catch {
            print("💾 Failed to load items: \(error)")
        }
        return items
    }

    func save(_ items: [Item]) {
        storageQueue.sync {

        let encoder = JSONEncoder()
        encoder.outputFormatting = .prettyPrinted
        do {
            let data = try encoder.encode(items)
            guard let fileURL = fileURL else {
                print("💾 No valid fileURL to save")
                return
            }
            try data.write(to: fileURL)
            print("💾 Saved \(items.count) item(s) to storage.json")
        } catch {
            print("💾 Failed to save items: \(error)")
        }
    }
    }

}
