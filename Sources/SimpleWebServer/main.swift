import Foundation
import Swifter

let server = HttpServer()
let lock = LockManager()

server["/items"] = { request in
    print("✅ Handling [\(request.method)][\(request.path)]")
    let items = StorageManager.shared.load()
    do {
        let data = try JSONEncoder().encode(items)
        print("✅ Returned \(items.count) items: \(items.map({ $0.id }))")
        return .ok(.data(data))
    } catch {
        print("❌ Encoding error: \(error)")
        return .internalServerError
    }
}

server["/items/:id"] = { request in
    lock.execute {
        let id = request.params[":id"] ?? ""
        print("✅ Handling [\(request.method)][\(request.path)][\(id)]")
        switch request.method {
        case "PUT":
            guard !id.isEmpty else {
                return .badRequest(nil)
            }
            guard let newItem = try? JSONDecoder().decode(Item.self, from: Data(request.body)) else {
                return .badRequest(nil)
            }
            var items = StorageManager.shared.load()
            guard let index = items.firstIndex(where: { $0.id == id })  else {
                // Insert new
                items.append(newItem)
                StorageManager.shared.save(items)
                print("✅ Created item with key: \(newItem.id)")
                return .created
            }
            items[index] = newItem
            StorageManager.shared.save(items)
            print("✅ Updated item with key: \(id)")
            return .ok(.text("Updated"))
           
        case "GET":
            let items = StorageManager.shared.load()
            guard !id.isEmpty else {
                do {
                    return .ok(.data(try JSONEncoder().encode(items)))
                } catch {
                    return .notFound
                }
            }
            guard let item = items.first(where: { $0.id == id }) else {
                return .notFound
            }
            do {
                return .ok(.data(try JSONEncoder().encode(item)))
            } catch {
                return .internalServerError
            }
           
        case "POST":
            guard var item = try? JSONDecoder().decode(Item.self, from: Data(request.body)) else {
                print("❌ Failed to decode POST body")
                return .badRequest(nil)
            }
            guard !id.isEmpty else {
                return .badRequest(nil)
            }
            item.id = id // Force the body key to be the param key
            var items = StorageManager.shared.load()
            if let index = items.firstIndex(where: { $0.id == id }) {
                items[index] = item
                StorageManager.shared.save(items)
                print("✅ Updated item with key: \(item.id)")
            } else {
                // Insert new
                items.append(item)
                StorageManager.shared.save(items)
                print("✅ Created item with key: \(item.id)")
            }
            return .created
        case "DELETE":
            guard !id.isEmpty else {
                return .badRequest(nil)
            }
            var items = StorageManager.shared.load()
            let originalCount = items.count
            items.removeAll { $0.id == id }
            if items.count < originalCount {
                StorageManager.shared.save(items)
                print("✅ Deleted item with key: \(id)")
                return .ok(.text("Deleted"))
            } else {
                print("❌ Item with key \(id) not found for deletion")
                return .notFound
            }
        default:
            return .badRequest(nil)
        }
    }
}

// MARK: - Start Server

do {
    try server.start(8080)
    print("✅ Server running at http://localhost:8080/")
    RunLoop.main.run()
} catch {
    print("❌ Failed to start server: \(error)")
}
