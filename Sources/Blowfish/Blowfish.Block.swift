extension Blowfish {
    @frozen public struct Block: Hashable {
        public let left: UInt32

        public let right: UInt32

        @inlinable
        public init(left: UInt32, right: UInt32) {
            self.left = left
            self.right = right
        }
    }
}

extension Blowfish.Block {
    @inlinable
    public init(_ bits: UInt64) {
        self.init(left: UInt32(truncatingIfNeeded: bits >> 32), right: UInt32(truncatingIfNeeded: bits))
    }
}

extension UInt64 {
    @inlinable
    public init(_ block: Blowfish.Block) {
        self = UInt64(block.left) << 32 | UInt64(block.right)
    }
}
