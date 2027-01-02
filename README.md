# blowfish

Use this package when a format or protocol you must support asks for the Blowfish block cipher: its key schedule, also with a salt as bcrypt needs it, and the encryption of one 64-bit block. Not for new designs.

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/blowfish", branch: "main")`
- `.product(name: "Blowfish", package: "blowfish")`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Blowfish` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Blowfish

- `Blowfish` (struct)
- `Blowfish.Block` (struct)
- `Blowfish.Error` (enum)
- `Blowfish.Key` (struct)
- `Blowfish.Salt` (struct)
