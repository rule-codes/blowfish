public struct Blowfish: Sendable {
    var words: [UInt32]
}

@available(*, unavailable, message: "the state is secret, and the time of a comparison tells it")
extension Blowfish: Equatable {}

@available(*, unavailable, message: "the state is secret, and the time of a comparison tells it")
extension Blowfish: Hashable {}

extension Blowfish {
    public static var initial: Self { Self(words: digits) }

    public init(key: Key) {
        self = .initial
        expand(key)
    }
}

extension Blowfish {
    static let boxes = 1024

    static let count = 1042
}

extension Blowfish {
    public func encrypt(_ block: inout Block) {
        block = Self.encrypted(block, words.span)
    }

    public func decrypt(_ block: inout Block) {
        let words = words.span
        var left = block.left ^ words[Self.boxes + 17]
        var right = block.right
        var round = 16
        while round > 0 {
            right ^= Self.mixed(left, words) ^ words[Self.boxes + round]
            left ^= Self.mixed(right, words) ^ words[Self.boxes + round - 1]
            round -= 2
        }
        block = Block(left: right ^ words[Self.boxes], right: left)
    }

    @inline(__always)
    private static func encrypted(_ block: Block, _ words: Span<UInt32>) -> Block {
        var left = block.left ^ words[boxes]
        var right = block.right
        var round = 1
        while round < 17 {
            right ^= mixed(left, words) ^ words[boxes + round]
            left ^= mixed(right, words) ^ words[boxes + round + 1]
            round += 2
        }
        return Block(left: right ^ words[boxes + 17], right: left)
    }

    @inline(__always)
    private static func mixed(_ half: UInt32, _ words: Span<UInt32>) -> UInt32 {
        let first = words[Int(half >> 24)]
        let second = words[0x100 | Int(half >> 16 & 0xff)]
        let third = words[0x200 | Int(half >> 8 & 0xff)]
        let fourth = words[0x300 | Int(half & 0xff)]
        return ((first &+ second) ^ third) &+ fourth
    }
}

extension Blowfish {
    public mutating func expand(_ key: Key, salt: Salt = .zero) {
        var words = words.mutableSpan
        for index in 0..<18 {
            words[Self.boxes + index] ^= key.words[index]
        }
        var block = Block(left: 0, right: 0)
        for index in 0..<521 {
            let half = index % 2 == 0 ? salt.first : salt.second
            block = Block(left: block.left ^ half.left, right: block.right ^ half.right)
            block = Self.encrypted(block, words.span)
            let place = (Self.boxes + 2 * index) % Self.count
            words[place] = block.left
            words[place + 1] = block.right
        }
    }
}
