import XCTest
@testable import MarinCore

final class ProgressTests: XCTestCase {
    func testLoadIsHiddenAtFirst() {
        XCTAssertFalse(MarinCore.Progress().showsLoad)
    }

    func testStartingOverBeforeBeatingTheGameDoesNotShowLoad() {
        var progress = MarinCore.Progress()
        progress.beginNewMarinGame()
        progress.beginNewMarinGame()
        XCTAssertFalse(progress.showsLoad)
    }

    func testBeatingTheGameAloneDoesNotShowLoad() {
        var progress = MarinCore.Progress()
        progress.beginNewMarinGame()
        progress.beatGame()
        XCTAssertFalse(progress.showsLoad)
    }

    func testANewMarinGameAfterBeatingTheGameShowsLoad() throws {
        var progress = MarinCore.Progress()
        progress.beginNewMarinGame()
        progress.beatGame()
        progress.beginNewMarinGame()
        XCTAssertTrue(progress.showsLoad)

        let data = try JSONEncoder().encode(progress)
        XCTAssertEqual(try JSONDecoder().decode(MarinCore.Progress.self, from: data), progress)
    }
}
