import Foundation

struct TextQuoteDashes: Equatable {
    static let step: CGFloat = 18
    static let slant: CGFloat = 3

    let height: CGFloat
    let offset: CGFloat
    let isMonochrome: Bool

    init(secondaryAlpha: CGFloat, hasTertiary: Bool) {
        isMonochrome = abs(secondaryAlpha - 0.2) < 0.001
        height = hasTertiary ? 6 : 9
        offset = hasTertiary ? (isMonochrome ? -2 : 0) : (isMonochrome ? -4 : 5)
    }

    func corners(width: CGFloat) -> [CGPoint] {
        [CGPoint(x: 0, y: Self.slant), CGPoint(x: width, y: 0), CGPoint(x: width, y: height), CGPoint(x: 0, y: height + Self.slant)]
    }

    static func count(filling length: CGFloat) -> Int { length > 0 ? Int(ceil(length / step)) : 0 }
}

enum TextQuoteShape {
    static func headerOrigin(in bar: CGRect, inset: CGFloat, ascent: CGFloat, height: CGFloat) -> CGPoint {
        CGPoint(x: bar.minX + inset, y: bar.minY + floor((bar.height - height) / 2) - 1 + ceil(ascent))
    }

    static func iconFrame(size: CGSize, in frame: CGRect, header: CGRect?) -> CGRect {
        guard let header else { return CGRect(origin: CGPoint(x: frame.maxX - 4 - size.width, y: frame.minY + 4), size: size) }
        return CGRect(origin: CGPoint(x: header.maxX - 3 - size.width, y: header.minY + (header.height - size.height) / 2), size: size)
    }
}
