import Testing
import SignalboxCore
@testable import Signalbox

@MainActor @Test func indicatorKeepsItsAnchorWhileThePopoverIsOpen() {
    let healthy = [ResourceLevel.green, .green, .green, .green]
    #expect(AppDelegate.indicatorSlots(for: [.green, .amber, .red, .unknown], previous: [], popoverShown: false) == [1, 2])
    #expect(AppDelegate.indicatorSlots(for: healthy, previous: [1], popoverShown: true) == [1])
    #expect(AppDelegate.indicatorSlots(for: healthy, previous: [1], popoverShown: false) == [])
    #expect(AppDelegate.indicatorSlots(for: healthy, previous: [], popoverShown: true) == [])
}
