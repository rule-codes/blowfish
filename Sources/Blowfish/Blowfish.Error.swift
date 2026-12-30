public import Cardinal

extension Blowfish {
    public enum Error: Swift.Error, Hashable {
        case keyLength(Cardinal)
    }
}
