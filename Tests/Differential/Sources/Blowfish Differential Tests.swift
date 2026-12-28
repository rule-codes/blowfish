import Blowfish
import Byte
import Cardinal
import Foundation
import Test_Differential
import Testing

@Suite(.timeLimit(.minutes(120)))
struct `Blowfish Differential Tests` {
    static let count = ProcessInfo.processInfo.environment["DIFFERENTIAL_INPUTS"].flatMap(UInt.init) ?? 10_000

    static let seed =
        ProcessInfo.processInfo.environment["DIFFERENTIAL_SEED"].flatMap(UInt64.init)
        ?? .random(in: .min ... .max)

    static let shards: UInt = 8

    static func property(_ name: String, shard: UInt) -> Test::Test.Property {
        let count = (Self.count + Self.shards - 1) / Self.shards
        let seed = Self.seed &+ UInt64(shard)
        print("\(name): \(count) inputs, shard \(shard) of \(Self.shards), seed \(Self.seed)")
        return Test::Test.Property(count: Cardinal(count), seed: seed)
    }

    @Test(arguments: 0..<shards)
    func `Blowfish blocks are libcrypto's`(shard: UInt) throws {
        let reference = try Test::Test.Differential.Libcrypto.Blowfish()
        try Test::Test.Differential.check(
            Self.property("Blowfish", shard: shard),
            on: Test::Test.Differential.inputs(length: 81)
        ) { input in
            let (block, key) = Self.parts(input)
            guard let schedule = try? Blowfish.Key(key.map(\.bitPattern)) else { return [] }
            let cipher = Blowfish(key: schedule)
            var encrypted = Blowfish.Block(block.reduce(0) { $0 << 8 | UInt64($1.bitPattern) })
            var decrypted = encrypted
            cipher.encrypt(&encrypted)
            cipher.decrypt(&decrypted)
            return [UInt64(encrypted), UInt64(decrypted)].flatMap { word in
                stride(from: 56, through: 0, by: -8).map { Byte(bitPattern: UInt8(truncatingIfNeeded: word >> UInt64($0))) }
            }
        } against: { (input: [Byte]) throws(Test::Test.Differential.Libcrypto.Error) in
            let (block, key) = Self.parts(input)
            return try reference.encrypted(block, key: key) + reference.decrypted(block, key: key)
        }
    }

    static func parts(_ input: [Byte]) -> (block: [Byte], key: [Byte]) {
        let length = 1 + Int(input[0].bitPattern) % 72
        return (Array(input[1..<9]), Array(input[9..<(9 + length)]))
    }
}
