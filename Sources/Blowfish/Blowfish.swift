public struct Blowfish: Sendable {
    var subkeys: InlineArray<18, UInt32>

    var box0: InlineArray<256, UInt32>
    var box1: InlineArray<256, UInt32>
    var box2: InlineArray<256, UInt32>
    var box3: InlineArray<256, UInt32>

    init() {
        subkeys = Self.subkeys
        box0 = Self.box0
        box1 = Self.box1
        box2 = Self.box2
        box3 = Self.box3
    }
}

extension Blowfish {
    public static var initial: Self { Self() }

    public init(key: Key) {
        self.init()
        expand(key)
    }
}

extension Blowfish {
    public func encrypt(_ block: inout Block) {
        var left = block.left ^ subkeys[0]
        var right = block.right
        var round = 1
        while round < 17 {
            right ^= mix(left) ^ subkeys[round]
            left ^= mix(right) ^ subkeys[round &+ 1]
            round &+= 2
        }
        block = Block(left: right ^ subkeys[17], right: left)
    }

    public func decrypt(_ block: inout Block) {
        var left = block.left ^ subkeys[17]
        var right = block.right
        var round = 16
        while round > 0 {
            right ^= mix(left) ^ subkeys[round]
            left ^= mix(right) ^ subkeys[round &- 1]
            round &-= 2
        }
        block = Block(left: right ^ subkeys[0], right: left)
    }

    @inline(__always)
    private func mix(_ half: UInt32) -> UInt32 {
        let first = box0[Int(half >> 24)]
        let second = box1[Int(half >> 16 & 0xff)]
        let third = box2[Int(half >> 8 & 0xff)]
        let fourth = box3[Int(half & 0xff)]
        return ((first &+ second) ^ third) &+ fourth
    }
}

extension Blowfish {
    public mutating func expand(_ key: Key, salt: Salt = .zero) {
        for index in subkeys.indices {
            subkeys[index] ^= key.words[index]
        }
        var block = Block(left: 0, right: 0)
        var (next, after) = (salt.first, salt.second)
        for index in 0..<9 {
            chain(&block, &next, &after)
            subkeys[2 * index] = block.left
            subkeys[2 * index + 1] = block.right
        }
        for index in 0..<128 {
            chain(&block, &next, &after)
            box0[2 * index] = block.left
            box0[2 * index + 1] = block.right
        }
        for index in 0..<128 {
            chain(&block, &next, &after)
            box1[2 * index] = block.left
            box1[2 * index + 1] = block.right
        }
        for index in 0..<128 {
            chain(&block, &next, &after)
            box2[2 * index] = block.left
            box2[2 * index + 1] = block.right
        }
        for index in 0..<128 {
            chain(&block, &next, &after)
            box3[2 * index] = block.left
            box3[2 * index + 1] = block.right
        }
    }

    @inline(__always)
    private func chain(_ block: inout Block, _ next: inout Block, _ after: inout Block) {
        block = Block(left: block.left ^ next.left, right: block.right ^ next.right)
        encrypt(&block)
        (next, after) = (after, next)
    }
}
