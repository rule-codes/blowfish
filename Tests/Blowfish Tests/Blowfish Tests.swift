import Blowfish
import Byte
import Cardinal
import Testing

struct `Blowfish Tests` {
    static func key(_ hex: String) throws -> Blowfish.Key {
        let digits = hex.compactMap(\.hexDigitValue)
        return try Blowfish.Key(stride(from: 0, to: digits.count, by: 2).map { Byte(bitPattern: UInt8(digits[$0] * 16 + digits[$0 + 1])) })
    }

    @Test(
        arguments: [
            ("0000000000000000", 0x0000_0000_0000_0000, 0x4EF9_9745_6198_DD78),
            ("FFFFFFFFFFFFFFFF", 0xFFFF_FFFF_FFFF_FFFF, 0x5186_6FD5_B85E_CB8A),
            ("3000000000000000", 0x1000_0000_0000_0001, 0x7D85_6F9A_6130_63F2),
            ("1111111111111111", 0x1111_1111_1111_1111, 0x2466_DD87_8B96_3C9D),
            ("0123456789ABCDEF", 0x1111_1111_1111_1111, 0x61F9_C380_2281_B096),
            ("1111111111111111", 0x0123_4567_89AB_CDEF, 0x7D0C_C630_AFDA_1EC7),
            ("0000000000000000", 0x0000_0000_0000_0000, 0x4EF9_9745_6198_DD78),
            ("FEDCBA9876543210", 0x0123_4567_89AB_CDEF, 0x0ACE_AB0F_C6A0_A28D),
            ("7CA110454A1A6E57", 0x01A1_D6D0_3977_6742, 0x59C6_8245_EB05_282B),
            ("0131D9619DC1376E", 0x5CD5_4CA8_3DEF_57DA, 0xB1B8_CC0B_250F_09A0),
            ("07A1133E4A0B2686", 0x0248_D438_06F6_7172, 0x1730_E577_8BEA_1DA4),
            ("3849674C2602319E", 0x5145_4B58_2DDF_440A, 0xA25E_7856_CF26_51EB),
            ("04B915BA43FEB5B6", 0x42FD_4430_5957_7FA2, 0x3538_82B1_09CE_8F1A),
            ("0113B970FD34F2CE", 0x059B_5E08_51CF_143A, 0x48F4_D088_4C37_9918),
            ("0170F175468FB5E6", 0x0756_D8E0_7747_61D2, 0x4321_93B7_8951_FC98),
            ("43297FAD38E373FE", 0x7625_14B8_29BF_486A, 0x13F0_4154_D69D_1AE5),
            ("07A7137045DA2A16", 0x3BDD_1190_4937_2802, 0x2EED_DA93_FFD3_9C79),
            ("04689104C2FD3B2F", 0x2695_5F68_35AF_609A, 0xD887_E039_3C2D_A6E3),
            ("37D06BB516CB7546", 0x164D_5E40_4F27_5232, 0x5F99_D04F_5B16_3969),
            ("1F08260D1AC2465E", 0x6B05_6E18_759F_5CCA, 0x4A05_7A3B_24D3_977B),
            ("584023641ABA6176", 0x004B_D6EF_0917_6062, 0x4520_31C1_E4FA_DA8E),
            ("025816164629B007", 0x480D_3900_6EE7_62F2, 0x7555_AE39_F59B_87BD),
            ("49793EBC79B3258F", 0x4375_40C8_698F_3CFA, 0x53C5_5F9C_B49F_C019),
            ("4FB05E1515AB73A7", 0x072D_43A0_7707_5292, 0x7A8E_7BFA_937E_89A3),
            ("49E95D6D4CA229BF", 0x02FE_5577_8117_F12A, 0xCF9C_5D7A_4986_ADB5),
            ("018310DC409B26D6", 0x1D9D_5C50_18F7_28C2, 0xD1AB_B290_658B_C778),
            ("1C587F1C13924FEF", 0x3055_3228_6D6F_295A, 0x55CB_3774_D13E_F201),
            ("0101010101010101", 0x0123_4567_89AB_CDEF, 0xFA34_EC48_47B2_68B2),
            ("1F1F1F1F0E0E0E0E", 0x0123_4567_89AB_CDEF, 0xA790_7951_08EA_3CAE),
            ("E0FEE0FEF1FEF1FE", 0x0123_4567_89AB_CDEF, 0xC39E_072D_9FAC_631D),
            ("0000000000000000", 0xFFFF_FFFF_FFFF_FFFF, 0x0149_33E0_CDAF_F6E4),
            ("FFFFFFFFFFFFFFFF", 0x0000_0000_0000_0000, 0xF21E_9A77_B71C_49BC),
            ("0123456789ABCDEF", 0x0000_0000_0000_0000, 0x2459_4688_5754_369A),
            ("FEDCBA9876543210", 0xFFFF_FFFF_FFFF_FFFF, 0x6B5C_5A9C_5D9E_0A5A),
            ("F0", 0xFEDC_BA98_7654_3210, 0xF9AD_597C_49DB_005E),
            ("F0E1", 0xFEDC_BA98_7654_3210, 0xE91D_21C1_D961_A6D6),
            ("F0E1D2", 0xFEDC_BA98_7654_3210, 0xE9C2_B70A_1BC6_5CF3),
            ("F0E1D2C3", 0xFEDC_BA98_7654_3210, 0xBE1E_6394_0864_0F05),
            ("F0E1D2C3B4", 0xFEDC_BA98_7654_3210, 0xB39E_4448_1BDB_1E6E),
            ("F0E1D2C3B4A5", 0xFEDC_BA98_7654_3210, 0x9457_AA83_B192_8C0D),
            ("F0E1D2C3B4A596", 0xFEDC_BA98_7654_3210, 0x8BB7_7032_F960_629D),
            ("F0E1D2C3B4A59687", 0xFEDC_BA98_7654_3210, 0xE87A_244E_2CC8_5E82),
            ("F0E1D2C3B4A5968778", 0xFEDC_BA98_7654_3210, 0x1575_0E7A_4F4E_C577),
            ("F0E1D2C3B4A596877869", 0xFEDC_BA98_7654_3210, 0x122B_A70B_3AB6_4AE0),
            ("F0E1D2C3B4A5968778695A", 0xFEDC_BA98_7654_3210, 0x3A83_3C9A_FFC5_37F6),
            ("F0E1D2C3B4A5968778695A4B", 0xFEDC_BA98_7654_3210, 0x9409_DA87_A90F_6BF2),
            ("F0E1D2C3B4A5968778695A4B3C", 0xFEDC_BA98_7654_3210, 0x884F_8062_5060_B8B4),
            ("F0E1D2C3B4A5968778695A4B3C2D", 0xFEDC_BA98_7654_3210, 0x1F85_031C_19E1_1968),
            ("F0E1D2C3B4A5968778695A4B3C2D1E", 0xFEDC_BA98_7654_3210, 0x79D9_373A_714C_A34F),
            ("F0E1D2C3B4A5968778695A4B3C2D1E0F", 0xFEDC_BA98_7654_3210, 0x9314_2887_EE3B_E15C),
            ("F0E1D2C3B4A5968778695A4B3C2D1E0F00", 0xFEDC_BA98_7654_3210, 0x0342_9E83_8CE2_D14B),
            ("F0E1D2C3B4A5968778695A4B3C2D1E0F0011", 0xFEDC_BA98_7654_3210, 0xA429_9E27_469F_F67B),
            ("F0E1D2C3B4A5968778695A4B3C2D1E0F001122", 0xFEDC_BA98_7654_3210, 0xAFD5_AED1_C1BC_96A8),
            ("F0E1D2C3B4A5968778695A4B3C2D1E0F00112233", 0xFEDC_BA98_7654_3210, 0x1085_1C0E_3858_DA9F),
            ("F0E1D2C3B4A5968778695A4B3C2D1E0F0011223344", 0xFEDC_BA98_7654_3210, 0xE6F5_1ED7_9B9D_B21F),
            ("F0E1D2C3B4A5968778695A4B3C2D1E0F001122334455", 0xFEDC_BA98_7654_3210, 0x64A6_E14A_FD36_B46F),
            ("F0E1D2C3B4A5968778695A4B3C2D1E0F00112233445566", 0xFEDC_BA98_7654_3210, 0x80C7_D7D4_5A54_79AD),
            ("F0E1D2C3B4A5968778695A4B3C2D1E0F0011223344556677", 0xFEDC_BA98_7654_3210, 0x0504_4B62_FA52_D080),
        ] as [(String, UInt64, UInt64)]
    )
    func `the vectors of Eric Young published by Bruce Schneier encrypt and decrypt`(key: String, plain: UInt64, cipher: UInt64) throws {
        let blowfish = Blowfish(key: try Self.key(key))
        var block = Blowfish.Block(plain)
        blowfish.encrypt(&block)
        #expect(UInt64(block) == cipher)
        blowfish.decrypt(&block)
        #expect(UInt64(block) == plain)
    }

    @Test(arguments: [0, 73] as [Cardinal])
    func `a key outside 1 to 72 bytes is refused`(count: Cardinal) {
        #expect(throws: Blowfish.Error.keyLength(count)) {
            try Blowfish.Key([Byte](repeating: Byte(bitPattern: 0x2a), count: count))
        }
    }

    @Test
    func `expanding the initial state is the key schedule`() throws {
        var expanded = Blowfish.initial
        expanded.expand(try Self.key("0123456789ABCDEF"))
        var block = Blowfish.Block(0x1111_1111_1111_1111)
        expanded.encrypt(&block)
        #expect(UInt64(block) == 0x61F9_C380_2281_B096)
    }

    @Test
    func `a salt changes the schedule`() throws {
        let key = try Self.key("0123456789ABCDEF")
        var (plain, salted) = (Blowfish.initial, Blowfish.initial)
        plain.expand(key)
        salted.expand(key, salt: Blowfish.Salt(Blowfish.Block(0), Blowfish.Block(1)))
        var (first, second) = (Blowfish.Block(0), Blowfish.Block(0))
        plain.encrypt(&first)
        salted.encrypt(&second)
        #expect(first != second)
    }

    @Test
    func `the key of a salt is the key of its bytes`() throws {
        let salt = Blowfish.Salt(Blowfish.Block(0x0123_4567_89AB_CDEF), Blowfish.Block(0xFEDC_BA98_7654_3210))
        var (first, second) = (Blowfish.Block(0), Blowfish.Block(0))
        Blowfish(key: Blowfish.Key(salt)).encrypt(&first)
        Blowfish(key: try Self.key("0123456789ABCDEFFEDCBA9876543210")).encrypt(&second)
        #expect(first == second)
    }
}
