import XCTest
@testable import LoomUI

final class TextQuoteShapeTests: XCTestCase {
    func testDashesDependOnTheNumberOfColorsAndTheFaintSecondOne() {
        let two = TextQuoteDashes(secondaryAlpha: 1, hasTertiary: false)
        XCTAssertEqual([two.height, two.offset], [9, 5])
        XCTAssertFalse(two.isMonochrome)
        let three = TextQuoteDashes(secondaryAlpha: 1, hasTertiary: true)
        XCTAssertEqual([three.height, three.offset], [6, 0])
        let faintTwo = TextQuoteDashes(secondaryAlpha: 0.2, hasTertiary: false)
        XCTAssertEqual([faintTwo.height, faintTwo.offset], [9, -4])
        XCTAssertTrue(faintTwo.isMonochrome)
        let faintThree = TextQuoteDashes(secondaryAlpha: 0.2005, hasTertiary: true)
        XCTAssertEqual([faintThree.height, faintThree.offset], [6, -2])
        XCTAssertFalse(TextQuoteDashes(secondaryAlpha: 0.202, hasTertiary: true).isMonochrome)
    }

    func testADashSlantsAcrossTheBar() {
        let dashes = TextQuoteDashes(secondaryAlpha: 1, hasTertiary: false)
        XCTAssertEqual(dashes.corners(width: 3), [CGPoint(x: 0, y: 3), CGPoint(x: 3, y: 0), CGPoint(x: 3, y: 9), CGPoint(x: 0, y: 12)])
    }

    func testDashesCoverTheWholeBar() {
        let counts = [-1, 0, 0.5, 18, 18.5, 36, 100].map { TextQuoteDashes.count(filling: $0) }
        XCTAssertEqual(counts, [0, 0, 1, 1, 2, 2, 6])
    }

    func testTheHeaderTitleSitsCenteredInItsBar() {
        let bar = CGRect(x: 10, y: 40, width: 200, height: 22)
        XCTAssertEqual(TextQuoteShape.headerOrigin(in: bar, inset: 8, ascent: 12.3, height: 16), CGPoint(x: 18, y: 55))
        XCTAssertEqual(TextQuoteShape.headerOrigin(in: bar, inset: 8, ascent: 12, height: 17), CGPoint(x: 18, y: 53))
    }

    func testTheIconMovesIntoTheHeader() {
        let frame = CGRect(x: 0, y: 10, width: 100, height: 60), size = CGSize(width: 12, height: 10)
        XCTAssertEqual(TextQuoteShape.iconFrame(size: size, in: frame, header: nil), CGRect(x: 84, y: 14, width: 12, height: 10))
        let header = CGRect(x: 0, y: 10, width: 100, height: 22)
        XCTAssertEqual(TextQuoteShape.iconFrame(size: size, in: frame, header: header), CGRect(x: 85, y: 16, width: 12, height: 10))
    }
}
