extension Blowfish {
    @frozen public struct Salt: Hashable {
        public let first: Block

        public let second: Block

        @inlinable
        public init(_ first: Block, _ second: Block) {
            self.first = first
            self.second = second
        }
    }
}

extension Blowfish.Salt {
    @inlinable
    public static var zero: Self { Self(Blowfish.Block(0), Blowfish.Block(0)) }
}
