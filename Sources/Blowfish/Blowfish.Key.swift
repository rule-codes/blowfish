public import Byte
internal import Cardinal

extension Blowfish {
    public struct Key: Sendable {
        let words: InlineArray<18, UInt32>

        public init(_ bytes: some Swift.Collection<Byte>) throws(Blowfish.Error) {
            let count = Cardinal(UInt(bytes.count))
            guard (1...72).contains(count) else { throw .keyLength(count) }
            var words = InlineArray<18, UInt32>(repeating: 0)
            var position = bytes.startIndex
            for index in 0..<72 {
                words[index / 4] = words[index / 4] << 8 | UInt32(bytes[position].bitPattern)
                bytes.formIndex(after: &position)
                if position == bytes.endIndex { position = bytes.startIndex }
            }
            self.words = words
        }
    }
}

extension Blowfish.Key {
    public init(_ salt: Blowfish.Salt) {
        words = [
            salt.first.left, salt.first.right, salt.second.left, salt.second.right,
            salt.first.left, salt.first.right, salt.second.left, salt.second.right,
            salt.first.left, salt.first.right, salt.second.left, salt.second.right,
            salt.first.left, salt.first.right, salt.second.left, salt.second.right,
            salt.first.left, salt.first.right,
        ]
    }
}
