@testable import AppBundle
import Common
import Testing

@MainActor
@Suite(.serializedGlobally)
struct FocusCacheTest {
    init() { setUpWorkspacesForTests() }

    // https://github.com/nikitabobko/AeroSpace/issues/1500
    @Test func testFocusUnminimizedWindow() {
        let root = Workspace.get(byName: name).rootTilingContainer
        let a = TestWindow.new(id: 1, parent: root)
        let b = TestWindow.new(id: 2, parent: root)
        assertTrue(a.focusWindow())
        updateFocusCache(a)

        b.bind(to: macosMinimizedWindowsContainer, adaptiveWeight: 1, index: INDEX_BIND_LAST)
        updateFocusCache(b) // macOS already focuses the window, but the tree is not yet normalized
        assertEquals(globalFocus.windowOrNil?.windowId, 1)

        b.bind(to: root, adaptiveWeight: 1, index: INDEX_BIND_LAST) // normalizeLayoutReason
        updateFocusCache(b)
        assertEquals(globalFocus.windowOrNil?.windowId, 2)
    }
}
