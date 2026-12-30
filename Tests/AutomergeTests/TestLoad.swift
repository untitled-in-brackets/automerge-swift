import Automerge
import XCTest

class LoadTestCase: XCTestCase {
    func testLoadingInvalidBytesThrowsLoadError() {
        XCTAssertThrowsError(try Document(Data([0x00, 0x01, 0x02]))) { error in
            XCTAssertTrue(error is LoadError, "Expected LoadError, got \(String(reflecting: type(of: error)))")
        }
    }
}
