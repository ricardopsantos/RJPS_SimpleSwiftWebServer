//
//  LockManager.swift
//  SimpleWebServer
//
//  Created by Ricardo Santos on 20/04/2025.
//
import os

// A class that provides thread synchronization using os_unfair_lock
final class LockManager {
    public init() {
        self.pointer = .allocate(capacity: 1)
        pointer.initialize(to: os_unfair_lock())
    }

    deinit {
        self.pointer.deinitialize(count: 1)
        self.pointer.deallocate()
    }

    public func lock() {
        os_unfair_lock_lock(pointer)
    }

    public func unlock() {
        os_unfair_lock_unlock(pointer)
    }

    public func tryLock() -> Bool {
        os_unfair_lock_trylock(pointer)
    }

    /**
     Executes the provided closure within a lock.
     - Parameter action: The closure to execute.
     - Returns: The result of the closure.
     */
    @discardableResult
    @inlinable
    public func execute<T>(_ action: () -> T) -> T {
        lock(); defer { self.unlock() }
        return action()
    }

    /**
     Tries to execute the provided closure within a lock. If the closure throws an error, it propagates the error.
     - Parameter action: The closure to execute.
     - Returns: The result of the closure.
     - Throws: An error if the closure throws an error.
     */
    @discardableResult
    @inlinable
    public func tryExecute<T>(_ action: () throws -> T) throws -> T {
        try execute { Result(catching: action) }.get()
    }

    // MARK: Private

    // Pointer to the os_unfair_lock
    private let pointer: os_unfair_lock_t
}
