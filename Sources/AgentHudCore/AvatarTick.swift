import Foundation

/// How often an animated avatar redraws. nil = not at all.
public enum AvatarTick {
    public static let busyInterval = 1.0 / 20
    public static let calmInterval = 1.0 / 6

    public static func interval(busy: Bool, stopped: Bool, visible: Bool, animated: Bool, reduceMotion: Bool) -> Double? {
        guard animated, !reduceMotion, visible, !stopped else { return nil }
        return busy ? busyInterval : calmInterval
    }
}
