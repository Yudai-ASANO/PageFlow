// The Swift Programming Language
// https://docs.swift.org/swift-book

import Foundation

public struct Page: Identifiable {
    public var id: Int
    
    public init(id: Int) {
        self.id = id
    }
}
