import IETF_RFC
import IETF_RFC_9114
import IETF_RFC_9204
import Testing

@Suite
struct `IETF.RFC.9204 Tests` {

    typealias Code = IETF.RFC.`9114`.Error.Code

    @Test(
        arguments: [
            (Code.qpackDecompressionFailed, 0x0200, "QPACK_DECOMPRESSION_FAILED"),
            (Code.qpackEncoderStream, 0x0201, "QPACK_ENCODER_STREAM_ERROR"),
            (Code.qpackDecoderStream, 0x0202, "QPACK_DECODER_STREAM_ERROR"),
        ] as [(Code, UInt64, String)]
    )
    func `a code of section 6 has its value and name`(code: Code, value: UInt64, name: String) {
        #expect(code.rawValue == value)
        #expect(IETF.RFC.`9204`.name(for: Code(rawValue: value)) == name)
    }

    @Test
    func `section 8.3 registers three codes that RFC 9114 does not define`() {
        #expect(IETF.RFC.`9204`.codes.map(\.rawValue) == [0x0200, 0x0201, 0x0202])
        #expect(IETF.RFC.`9204`.codes.allSatisfy { !$0.isDefined && !$0.isReserved })
    }

    @Test(arguments: [0x0100, 0x01FF, 0x0203] as [UInt64])
    func `another code has no name here`(value: UInt64) {
        #expect(IETF.RFC.`9204`.name(for: Code(rawValue: value)) == nil)
    }
}
