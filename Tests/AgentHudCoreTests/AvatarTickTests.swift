import Testing
@testable import AgentHudCore

@Suite struct AvatarTickTests {
    @Test func busyIsFasterThanCalm() {
        let busy = AvatarTick.interval(busy: true, stopped: false, visible: true, animated: true, reduceMotion: false)
        let calm = AvatarTick.interval(busy: false, stopped: false, visible: true, animated: true, reduceMotion: false)
        #expect(busy == AvatarTick.busyInterval)
        #expect(calm == AvatarTick.calmInterval)
        #expect(busy! < calm!)
    }

    @Test func noTickWhenHiddenOffOrStopped() {
        #expect(AvatarTick.interval(busy: true, stopped: false, visible: false, animated: true, reduceMotion: false) == nil)
        #expect(AvatarTick.interval(busy: true, stopped: false, visible: true, animated: false, reduceMotion: false) == nil)
        #expect(AvatarTick.interval(busy: true, stopped: false, visible: true, animated: true, reduceMotion: true) == nil)
        #expect(AvatarTick.interval(busy: false, stopped: true, visible: true, animated: true, reduceMotion: false) == nil)
    }
}
