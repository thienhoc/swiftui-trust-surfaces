import XCTest
@testable import WiStudioTrustSurfaces

final class TrustSurfacesTests: XCTestCase {
    func testConfidenceIsClampedAndReviewIsExplicit() {
        let low = ConfidenceField(id: "low", label: "Low", value: nil, confidence: -0.2)
        let high = ConfidenceField(id: "high", label: "High", value: "known", confidence: 1.2)

        XCTAssertEqual(low.confidence, 0)
        XCTAssertTrue(low.needsReview)
        XCTAssertEqual(high.confidence, 1)
        XCTAssertFalse(high.needsReview)
    }

    func testConcentricRadiusNeverDropsBelowFourPoints() {
        XCTAssertEqual(concentricRadius(parent: 16, padding: 20), 4)
        XCTAssertEqual(concentricRadius(parent: 32, padding: 8), 24)
    }
}
