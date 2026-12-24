import Foundation

/// What the player has done across every game, kept when a new game begins.
public struct Progress: Equatable, Codable, Sendable {
    /// True once the player has beaten the game.
    public private(set) var hasBeatenGame = false
    /// True once the player has beaten the game and then begun a new game with Marin.
    /// Carrying on with the second generation does not count.
    public private(set) var hasSecondMarinGame = false

    public init() {}

    /// Load is only needed once there can be more than one game to choose between.
    public var showsLoad: Bool { hasSecondMarinGame }

    /// Call when the player beats the game. Nothing calls this yet: the ending is not built.
    public mutating func beatGame() {
        hasBeatenGame = true
    }

    /// Call when the player begins a new game with Marin.
    public mutating func beginNewMarinGame() {
        if hasBeatenGame {
            hasSecondMarinGame = true
        }
    }
}
